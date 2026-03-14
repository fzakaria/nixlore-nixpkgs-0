From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: UI scaling issue
Date: Sat, 14 Mar 2026 10:19:22 +0000
Message-ID: <487639.c4060227101@nixpkgs.nixlore.dev>
In-Reply-To: <487639@nixpkgs.nixlore.dev>
References: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639#issuecomment-4060227101
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My QT_ vars are only these:
```
QT_QPA_PLATFORMTHEME=qt5ct
QT_QPA_PLATFORM=wayland;xcb
QT_PLUGIN_PATH=...
```
I have just now tested the new version in nixpkgs 25.11 from https://github.com/NixOS/nixpkgs/pull/498183
and that one scaled correctly.

I started it with `nix run nixpkgs#linphonePackages.linphone-desktop`.

Running `nix run nixpkgs#linphonePackages.linphone-desktop` is scaled wrong.
Maybe it is, because the dependencies are different, since I am then using it from the unstable branch and that causes the issue. Probably need to wait for nixos 26.05.
