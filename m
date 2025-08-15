From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Fri, 15 Aug 2025 04:02:10 +0000
Message-ID: <433873.rc2278178984@nixpkgs.nixlore.dev>
In-Reply-To: <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev> <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#discussion_r2278178984
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/zero-cache.nix b/nixos/modules/services/databases/zero-cache.nix
> @@ -0,0 +1,81 @@
> [...]
> +let
> +  cfg = config.services.zero-cache;
> +  inherit (lib)
> +    mkEnableOption
> +    mkIf
> +    ;
> +
> +  litestream = pkgs.buildGoModule rec {

hol up, are they not packaged in Nixpkgs? if no, package them normally (again, consult the docs)
