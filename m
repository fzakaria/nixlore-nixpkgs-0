From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sun, 09 Aug 2026 12:35:59 +0000
Message-ID: <550771.rc3743806193@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3743806193
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -52,13 +60,21 @@ in
> [...]
> +        '';
>        };
> 
> -      environmentFile = lib.mkOption {
> -        type = with lib.types; nullOr path;
> -        default = null;
> -        description = "Environment file, usefult to provide secrets to the service";
> +      environmentFiles = lib.mkOption {

Similar definitions already exist in inxpkgs: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22environmentFiles%20%3D%20lib.mkOption%22&type=code
