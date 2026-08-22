From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Sat, 22 Aug 2026 21:48:19 +0000
Message-ID: <550580.rc3837095202@nixpkgs.nixlore.dev>
In-Reply-To: <550580.rc3837005112@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.rc3837005112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3837095202
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -131,6 +195,144 @@ in
> [...]
> +            '';
> +          };
> +        };
> +        type = lib.types.attrsOf (
> +          lib.types.submodule {
> +            options = {
> +              body = lib.mkOption {
> +                type = lib.types.str;

Lol, I messed up, I thought of `readOnly`, which is a bool... I thought that was `required`... my bad!
