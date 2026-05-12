From: "xeals" <xeals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: 1.0.0.4080 -> 1.1.0.6085
Date: Tue, 12 May 2026 04:20:27 +0000
Message-ID: <518550.rc3223664020@nixpkgs.nixlore.dev>
In-Reply-To: <518550.rc3215075643@nixpkgs.nixlore.dev>
References: <518550@nixpkgs.nixlore.dev> <518550.rc3215075643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518550#discussion_r3223664020
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
> @@ -82,9 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -s "$out/share/clonehero/Resources/UnityPlayer.png" "$out/share/icons/hicolor/128x128/apps/clonehero.png"
>      install -Dm644 "$desktopItem/share/applications/clonehero.desktop" "$out/share/applications/clonehero.desktop"
>  
> -    mkdir -p "$doc/share/doc/clonehero"
> -    cp -r CLONE_HERO_MANUAL.{pdf,txt} Custom EULA.txt THIRDPARTY.txt "$doc/share/doc/clonehero"
> -
>      runHook postInstall

Works for me
