From: "hpenney2" <hpenney2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.spectacle: segfault upon saving video recording
Date: Sun, 08 Mar 2026 22:31:19 +0000
Message-ID: <464035.c4020157918@nixpkgs.nixlore.dev>
In-Reply-To: <464035@nixpkgs.nixlore.dev>
References: <464035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464035#issuecomment-4020157918
X-GitHub-Login: hpenney2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable and I can reproduce this issue with default NVIDIA proprietary drivers (RTX 3060 Ti). Full screen recordings seem to be okay and not crash actually, and with a region recording, for me, the recording _is_ actually saved, but the preview UI seems to fail to render after saving and then crashes.

I'm experiencing this just when Spectacle closes as well after capturing a region screenshot (please let me know if this should be separated into a different issue, however). The file is saved fine and the preview displays normally, but shortly after closing it, KDE Plasma catches the crash and notifies about it in the system tray (DrKonqi).
This seems to happen even if Spectacle is opened and then I immediately chose "Cancel".
