From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] lomiri-qt6: init
Date: Fri, 10 Jul 2026 11:50:56 +0000
Message-ID: <467662.rc3558661090@nixpkgs.nixlore.dev>
In-Reply-To: <467662.rc3556792885@nixpkgs.nixlore.dev>
References: <467662@nixpkgs.nixlore.dev> <467662.rc3556792885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467662#discussion_r3558661090
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1066,6 +1066,8 @@ mapAliases {
>    libpthreadstubs = libpthread-stubs; # Added 2025-02-04
>    libpulseaudio-vanilla = throw "'libpulseaudio-vanilla' has been renamed to/replaced by 'libpulseaudio'"; # Converted to throw 2025-10-27
>    libqt5pas = throw "'libqt5pas' has been renamed to/replaced by 'libsForQt5.libqtpas'"; # Converted to throw 2025-10-27
> +  libqtdbusmock = warnAlias "'libqtdbusmock' has been renamed to 'libsForQt5.libqtdbusmock'"; # Added 2026-03-10
> +  libqtdbustest = warnAlias "'libqtdbustest' has been renamed to 'libsForQt5.libqtdbustest'"; # Added 2026-03-10

Ah oops, I was treating them like `throw`s… Will fix + backport ASAP.
