From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Tue, 30 Sep 2025 21:03:01 +0000
Message-ID: <444137.c3353798151@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#issuecomment-3353798151
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now wrote a module and patched the autostart .desktop file because with the original path it failed to load `QtQuick.Controls`.
However I noticed that the path in the autostart file is not the path used when running `librepods` directly (which is `/run/wrappers/wrappers.LUhfWBFYDz/librepods`). This doesn't cause any problems beside the title bar not being fully white.

But it might be better to fix this upstream and to obtain the right path.

[https://github.com/kavishdevar/librepods/blob/main/linux/autostartmanager.hpp#L58](https://github.com/kavishdevar/librepods/blob/main/linux/autostartmanager.hpp#L58)
