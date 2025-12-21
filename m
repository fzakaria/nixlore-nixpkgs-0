From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: add desktop item and icons
Date: Sun, 21 Dec 2025 16:33:48 +0000
Message-ID: <472389.rc2637945552@nixpkgs.nixlore.dev>
In-Reply-To: <472389.rc2637905820@nixpkgs.nixlore.dev>
References: <472389@nixpkgs.nixlore.dev> <472389.rc2637905820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472389#discussion_r2637945552
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
> @@ -26,6 +28,28 @@ buildNpmPackage rec {
> [...]
> +      desktopName = "LX Music Desktop";
> +      exec = pname;
> +      genericName = "Music Player";
> +      icon = pname;
> +      mimeTypes = [ "x-scheme-handler/lxmusic" ];
> +      name = pname;
> +      startupNotify = false;
> +      startupWMClass = pname;

Replace `pname` with actual value, unless there are really people overriding `pname` with good reason (you have to use `finalAttrs` in that case)
