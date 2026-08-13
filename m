From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: use configured nix package
Date: Thu, 13 Aug 2026 13:12:12 +0000
Message-ID: <552257.rc3775632494@nixpkgs.nixlore.dev>
In-Reply-To: <552257.rc3775274592@nixpkgs.nixlore.dev>
References: <552257@nixpkgs.nixlore.dev> <552257.rc3775274592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552257#discussion_r3775632494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -152,7 +152,7 @@ let
>            printf "%s" "$modules" > "$modulesPath"
>            export NIX_STORE_DIR=$TMPDIR/store
>            export NIX_STATE_DIR=$TMPDIR/state
> -          ${pkgs.buildPackages.nix}/bin/nix-instantiate \
> +          ${config.nix.package}/bin/nix-instantiate \

No, but how would we use buildPackages here?
