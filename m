From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Tue, 20 Oct 2026 08:39:57 +0000
Message-ID: <571418.rc4323068807@nixpkgs.nixlore.dev>
In-Reply-To: <571418.rc4319519691@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.rc4319519691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4323068807
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  patchelf,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  versionCheckHook,
> +  craft-fonts,

Would it be ok to keep using the shared craft-fonts package and bump it when needed? The release.yml pin might only be for upstream’s AppImage/Flatpak builds.
