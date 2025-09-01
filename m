From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: patch lockfile to fix mismatched NPM/Cargo versions of Tauri
Date: Mon, 01 Sep 2025 13:41:44 +0000
Message-ID: <439100.rc2314000716@nixpkgs.nixlore.dev>
In-Reply-To: <439100.patch.6de5f37cdbbe@nixpkgs.nixlore.dev>
References: <439100@nixpkgs.nixlore.dev> <439100.patch.6de5f37cdbbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439100#discussion_r2314000716
X-GitHub-Login: alyssais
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

Can you link to your upstream patch submission?
