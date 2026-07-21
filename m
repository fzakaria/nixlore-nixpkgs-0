From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Tue, 21 Jul 2026 15:48:43 +0000
Message-ID: <543561.rc3623594130@nixpkgs.nixlore.dev>
In-Reply-To: <543561.rc3623272188@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.rc3623272188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3623594130
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
> @@ -2,25 +2,13 @@
> [...]
> -  "pidgin@muffinmad" = callPackage ./pidgin-im-integration { };
>    "pop-shell@system76.com" = callPackage ./pop-shell { };
> -  "sound-output-device-chooser@kgshank.net" = callPackage ./sound-output-device-chooser { };
>    "systemd-manager@hardpixel.eu" = callPackage ./systemd-manager { };
> -  "taskwhisperer-extension@infinicode.de" = callPackage ./taskwhisperer { };
> -  "tilingnome@rliang.github.com" = callPackage ./tilingnome { };
> -  "TopIcons@phocean.net" = callPackage ./topicons-plus { };
> -  # Can be removed when https://github.com/hardpixel/unite-shell/issues/353 resolved

ah yeah, I meant to update the comment instead.
