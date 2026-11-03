From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: option docs: options should have 'examples' for showing multiple possible values
Date: Tue, 03 Nov 2026 11:34:18 +0000
Message-ID: <582647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582647
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently options can only add "example"

Some people used lists to show multiple possible values
```nix
      package = lib.mkOption {
        type = lib.types.package;
        default = pkgs.nix;
        defaultText = lib.literalExpression "pkgs.nix";
        description = ''
          This option specifies the Nix package instance to use throughout the system.
        '';
        example = [ "pkgs.a" "pkgs.a.b" "pkgs.c"];
      };
```
Gets rendered as:

https://github.com/user-attachments/assets/fac2803d-8ca1-46cf-9891-0b26b2d56de8

Could be confusing since it shows as a literal list.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582647
