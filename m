From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-wakatime-ls: init at 0.1.10
Date: Mon, 08 Jun 2026 17:10:44 +0000
Message-ID: <512098.rc3375041746@nixpkgs.nixlore.dev>
In-Reply-To: <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
References: <512098@nixpkgs.nixlore.dev> <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512098#discussion_r3375041746
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-wakatime-ls/package.nix b/pkgs/by-name/ze/zed-wakatime-ls/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +# Usage:
> +# Add "zed-wakatime-ls" to programs.zed-editor.extraPackages in home-manager
> +# or just globally in home.packages or environment.systemPackages
> +# to allow the WakaTime extension to find and run the language server
> +# This will resolve https://github.com/wakatime/zed-wakatime/issues/55
> +# without requiring nix-ld
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
finalAttrs is prefered over rec . just don't forget to close the )
