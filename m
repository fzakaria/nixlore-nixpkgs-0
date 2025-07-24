From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Thu, 24 Jul 2025 04:57:26 +0000
Message-ID: <427952.rc2227340750@nixpkgs.nixlore.dev>
In-Reply-To: <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev> <427952.patch.2c1c7419c04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#discussion_r2227340750
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
> @@ -0,0 +1,135 @@
> [...]
> +      '';
> +    };
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.automatic-ripping-machine;
> +      description = "Which ARM package to use (override for testing or different version).";
> +    };

```suggestion
    package = mkPackageOption pkgs "automatic-ripping-machine" { };
```
another shortcut
