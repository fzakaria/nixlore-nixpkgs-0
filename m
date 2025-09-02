From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: patch lockfile to fix mismatched NPM/Cargo versions of Tauri
Date: Tue, 02 Sep 2025 00:22:13 +0000
Message-ID: <439100.rc2314683768@nixpkgs.nixlore.dev>
In-Reply-To: <439100.rc2314000716@nixpkgs.nixlore.dev>
References: <439100@nixpkgs.nixlore.dev> <439100.rc2314000716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439100#discussion_r2314683768
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -33,10 +33,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      src
> +      patches
> +      ;
> +    hash = "sha256-ehXGLpCCN+BNqtwjEatcfR0kQHj5WOofTDR5mLSVW0U=";
>    };
>  
> +  patches = [
> +    ./update-tauri.patch

Whoops, sorry about that! It's https://github.com/gulbanana/gg/pull/68, I removed the loose patch file in this one.
