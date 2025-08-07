From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Thu, 07 Aug 2025 15:46:11 +0000
Message-ID: <430636.rc2260736561@nixpkgs.nixlore.dev>
In-Reply-To: <430636.r3097672441@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev> <430636.r3097672441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#discussion_r2260736561
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix
> @@ -45,8 +45,8 @@
>        ln -sfT ${pkgs.plasma5Packages.konsole}/share/applications/org.kde.konsole.desktop ${
>          desktopDir + "org.kde.konsole.desktop"
>        }
> -      ln -sfT ${pkgs.calamares-nixos}/share/applications/io.calamares.calamares.desktop ${
> -        desktopDir + "io.calamares.calamares.desktop"
> +      ln -sfT ${pkgs.calamares-nixos}/share/applications/calamares.desktop ${
> +        desktopDir + "calamares.desktop"

Is this a deliberate upstream change? It seems odd for them to move away from the increasingly‐common reversed DNS format.

Please squash these changes into another commit to reduce the number of broken in‐between states.
