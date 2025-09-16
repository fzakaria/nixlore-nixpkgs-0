From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: 1.1 -> 1.1.8
Date: Tue, 16 Sep 2025 13:41:23 +0000
Message-ID: <440646.rc2352562036@nixpkgs.nixlore.dev>
In-Reply-To: <440646.rc2352099979@nixpkgs.nixlore.dev>
References: <440646@nixpkgs.nixlore.dev> <440646.rc2352099979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440646#discussion_r2352562036
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candle/package.nix b/pkgs/by-name/ca/candle/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  patchFlags = [ "-p2" ];
> +
> +  nativeBuildInputs = [ qt5.qmake ];
> +
> +  buildInputs = [
> +    qt5.qtbase
> +    qt5.qtserialport
> +    qt5.wrapQtAppsHook

Thanks. Fixed it as suggested
