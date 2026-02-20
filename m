From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deezer-desktop: init at 7.1.100
Date: Fri, 20 Feb 2026 12:54:28 +0000
Message-ID: <488329.rc2833071020@nixpkgs.nixlore.dev>
In-Reply-To: <488329.rc2830397230@nixpkgs.nixlore.dev>
References: <488329@nixpkgs.nixlore.dev> <488329.rc2830397230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488329#discussion_r2833071020
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer/package.nix b/pkgs/by-name/de/deezer/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/bin $out/opt $out/share $out/share/applications $out/share/icons/hicolor/scalable/apps
> +
> +    sed -i 's/run\.sh/deezer/g' deezer-desktop-${version}-${archDir}/resources/dev.aunetx.deezer.desktop
> +    sed -i 's/dev.aunetx.deezer/deezer/g' deezer-desktop-${version}-${archDir}/resources/dev.aunetx.deezer.desktop

I did it. Thank you for the suggestion !
