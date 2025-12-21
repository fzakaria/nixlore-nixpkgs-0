From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: add desktop item and icons
Date: Sun, 21 Dec 2025 16:31:33 +0000
Message-ID: <472389.rc2637944429@nixpkgs.nixlore.dev>
In-Reply-To: <472389.rc2637905820@nixpkgs.nixlore.dev>
References: <472389@nixpkgs.nixlore.dev> <472389.rc2637905820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472389#discussion_r2637944429
X-GitHub-Login: StarryReverie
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

My bad, I forgot about that. I'd like to know what the proper way for handling this is? Should I change the hardcoded package name in the install phase, or replace `pname`s with its actual value?
