From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Fri, 19 Sep 2025 19:10:41 +0000
Message-ID: <444137.rc2364214891@nixpkgs.nixlore.dev>
In-Reply-To: <444137.rc2364162628@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.rc2364162628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2364214891
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    kdePackages.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qt6.qtbase
> +    qt6.qtconnectivity
> +    qt6.qtmultimedia
> +    pulseaudio

But I need pactl (the program launches it)

That's why I had pulseaudio in `$PATH`

`qtWrapperArgs = [ ''--prefix PATH : ${pulseaudio}/bin'' ];`
