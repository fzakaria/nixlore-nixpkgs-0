From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Fri, 29 Aug 2025 03:23:23 +0000
Message-ID: <437584.rc2309030770@nixpkgs.nixlore.dev>
In-Reply-To: <437584.rc2305088406@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev> <437584.rc2305088406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#discussion_r2309030770
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
> @@ -65,6 +65,8 @@ mkMesonExecutable (finalAttrs: {
>                mkdir -p "$HOME"
>              ''
>              + ''
> +              # Needed for nix_api_util_context.nix_store_get_storedir_default
> +              export NIX_STATE_DIR=$(mktemp -d)

Ah I see. I think that change is unfortunate, but I won't hold it against this PR of course then.
