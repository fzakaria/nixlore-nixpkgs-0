From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.8 -> 1.0.9
Date: Tue, 20 Oct 2026 11:50:44 +0000
Message-ID: <576258.rc4324600354@nixpkgs.nixlore.dev>
In-Reply-To: <576258.patch.4c1e2ecab37d@nixpkgs.nixlore.dev>
References: <576258@nixpkgs.nixlore.dev> <576258.patch.4c1e2ecab37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576258#discussion_r4324600354
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
> @@ -1,182 +1,78 @@
> [...]
> +        mv $out/bin/dolphin-emu $out/bin/dolphin-emu-primehack
> +        mv $out/bin/dolphin-emu-nogui $out/bin/dolphin-emu-primehack-nogui
> +        mv $out/bin/dolphin-tool $out/bin/dolphin-tool-primehack
> +        mv $out/share/man/man6/dolphin-emu.6 $out/share/man/man6/dolphin-emu-primehack.6
> +        mv $out/share/man/man6/dolphin-emu-nogui.6 $out/share/man/man6/dolphin-emu-primehack-nogui.6
> +        mv $out/share/icons/hicolor/256x256/apps/dolphin-emu.png $out/share/icons/hicolor/256x256/apps/dolphin-emu-primehack.png
> +        mv $out/share/icons/hicolor/scalable/apps/dolphin-emu.svg $out/share/icons/hicolor/scalable/apps/dolphin-emu-primehack.svg
> +        mv $out/share/applications/dolphin-emu.desktop $out/share/applications/dolphin-emu-primehack.desktop

You could use brace expansion to shorten these to, for example, `mv $out/bin/dolphin-emu{,-primehack}`. Although some readers might find that less readable.
