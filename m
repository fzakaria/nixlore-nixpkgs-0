From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: add missing dependencies
Date: Wed, 15 Oct 2025 22:45:31 +0000
Message-ID: <449426.rc2434149558@nixpkgs.nixlore.dev>
In-Reply-To: <449426.patch.fdf261415571@nixpkgs.nixlore.dev>
References: <449426@nixpkgs.nixlore.dev> <449426.patch.fdf261415571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449426#discussion_r2434149558
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -94,6 +94,9 @@ in
>            pop-icon-theme
>            pop-launcher
>            xdg-user-dirs
> +          pulseaudio
> +          glib
> +          networkmanagerapplet

Nit: keep the list sorted.
