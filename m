From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 18:10:36 +0000
Message-ID: <519148.rc3236478140@nixpkgs.nixlore.dev>
In-Reply-To: <519148.rc3235995772@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.rc3235995772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236478140
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -25,22 +25,6 @@ let
> [...]
> -    load-module module-native-protocol-unix
> -    load-module module-default-device-restore
> -    load-module module-always-sink
> -    load-module module-intended-roles
> -    load-module module-suspend-on-idle
> -    load-module module-position-event-sounds
> -  '';
> -

Oh yeah I don’t think we need to support Pulse here (or at all really). I just wasn’t sure why it was in that commit.
