From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gg-jj:_0.29.0_=E2=86=92_0.37.2?=
Date: Mon, 02 Feb 2026 21:17:10 +0000
Message-ID: <486321.rc2756148808@nixpkgs.nixlore.dev>
In-Reply-To: <486321.patch.911ddc68e427@nixpkgs.nixlore.dev>
References: <486321@nixpkgs.nixlore.dev> <486321.patch.911ddc68e427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486321#discussion_r2756148808
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -39,14 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>        ;
> -    hash = "sha256-ehXGLpCCN+BNqtwjEatcfR0kQHj5WOofTDR5mLSVW0U=";
> +    hash = "sha256-jAzIaLRACIDjsn8bHTr3erBoC/02jz8xhyHpFxwH+Y4=";
>    };
>  
> -  patches = [
> -    # Remove after https://github.com/gulbanana/gg/pull/68 is released
> -    ./update-tauri-npm-to-match-cargo.patch

Also delete the file.
