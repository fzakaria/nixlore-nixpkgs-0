From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Sat, 30 Aug 2025 13:41:50 +0000
Message-ID: <437584.rc2311947877@nixpkgs.nixlore.dev>
In-Reply-To: <437584.rc2305088406@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev> <437584.rc2305088406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#discussion_r2311947877
X-GitHub-Login: philiptaron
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

I've cherry-picked the changes in this PR that were part of the modular packaging.
