{
  description = "Standalone NVF Home-Manager config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nvf, home-manager, ... }:
    let
      system = "x86_64-linux";
    in {
      homeManagerModules.default = { ... }: {
        imports = [ nvf.homeManagerModules.nvf ];

        programs.nvf = {
          enable = true;
          enableManpages = true;

          settings = {
            number = true;
            relativenumber = true;
          };
            lsp = {
              enable = true;
          };
        };
      };
    };
}

