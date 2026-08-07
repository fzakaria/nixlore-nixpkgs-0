From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.54 -> 1.11.1
Date: Fri, 07 Aug 2026 15:17:51 +0000
Message-ID: <550174.rc3736795259@nixpkgs.nixlore.dev>
In-Reply-To: <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
References: <550174@nixpkgs.nixlore.dev> <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550174#discussion_r3736795259
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
> @@ -75,9 +80,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  cmakeFlags = [
> +    "-DWITH_GNOME45=ON"
> +    "-DHAVE_WAYLAND:BOOL=TRUE"
> +    "-DLOCALINSTALL:BOOL=TRUE"
> +    "-DGSETTINGS_COMPILE:BOOL=ON"
> +  ];
> +
> +  patches = [ ./fix-workrave-paths.patch ];

Add reference to https://github.com/NixOS/nixpkgs/pull/546163#issuecomment-5118355885
