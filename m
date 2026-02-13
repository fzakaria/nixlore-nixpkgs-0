From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Fri, 13 Feb 2026 20:12:53 +0000
Message-ID: <489947.c3899229894@nixpkgs.nixlore.dev>
In-Reply-To: <489947@nixpkgs.nixlore.dev>
References: <489947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489947#issuecomment-3899229894
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot  @cmspam , your patch worked for me.
I get following package versions after the new rebuild:
initrd-linux: 6.18.9 removed, -72.8 MiB
initrd-linux-cachyos-latest-zen4: 6.19 added, 73.1 MiB
linux: 6.18.9, 6.18.9-modules removed, -203.4 MiB
linux-cachyos-latest-zen4: 6.19, 6.19-modules added, 217.0 MiB
nvidia-open: 6.18.9-590.48.01 → 6.19-590.48.01, 631.5 KiB
nvidia-settings: 590.48.01 added, 1.7 MiB
nvidia-x11: 580.126.09-6.12.69, 580.126.09-6.18.9, 590.48.01-6.18.9 → 580.126.09-6.18.10, 580.126.09-6.19, 590.48.01-6.19, 9.8 MiB

So linux-cachyos-latest-zen4 - from https://github.com/xddxdd/nix-cachyos-kernel - compiles fine now on 6.19
