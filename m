From: "ponfertato" <ponfertato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Mon, 09 Nov 2026 19:03:14 +0000
Message-ID: <574139.rc4516754018@nixpkgs.nixlore.dev>
In-Reply-To: <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4516754018
X-GitHub-Login: ponfertato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +let
> +  pname = "epic-games-launcher";
> +  version = "0.104.0";
> +  # Build identifier that upstream appends to the version in the download path
> +  build = "g2229d5c";
> +
> +  src = fetchurl {
> +    url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.AppImage";

This is no longer available; Epic Games is changing the AppImage to a Deb package
