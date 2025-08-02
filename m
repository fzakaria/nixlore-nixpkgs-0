From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BK7231GUIFlashTool: init at 50
Date: Sat, 02 Aug 2025 00:49:58 +0000
Message-ID: <430231.rc2249043228@nixpkgs.nixlore.dev>
In-Reply-To: <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
References: <430231@nixpkgs.nixlore.dev> <430231.patch.494e60faa8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430231#discussion_r2249043228
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix b/pkgs/by-name/bk/BK7231GUIFlashTool/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  gtk2,
> +  imagemagick,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +}:
> +
> +stdenv.mkDerivation rec {

nit: might be worth adding `finalAttrs` since it [enables overrides](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
