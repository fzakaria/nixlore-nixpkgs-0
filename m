From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fwupd is broken with secureboot
Date: Sat, 15 Aug 2026 02:03:35 +0000
Message-ID: <534574.c5299973188@nixpkgs.nixlore.dev>
In-Reply-To: <534574@nixpkgs.nixlore.dev>
References: <534574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534574#issuecomment-5299973188
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the same big w/26.05. Rend0e's workaround worked.
```
~ ❯ fwupdmgr update
╔══════════════════════════════════════════════════════════════════════════════╗
║ System Firmware を 0.1.12 から 0.1.15 にアップグレードしますか?              ║
╠══════════════════════════════════════════════════════════════════════════════╣
║ Lenovo ThinkPad T14 Gen 6 System Firmware Version 1.15                       ║
║                                                                              ║
║ This stable release fixes the following issues:                              ║
║                                                                              ║
║ • Update includes a security fix.                                            ║
║                                                                              ║
║ 損傷を避けるため、アップデート中は 21QGCTO1WW                                ║
║ を電源に接続したままにしておく必要があります。                               ║
╚══════════════════════════════════════════════════════════════════════════════╝
操作を実行しますか? [Y|n]: 
認証しています…          ▕⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿▏⣿⣿⣿▏  1 分未満です…
/nix/store/4mr5illraf66m60fd7clfpihgclybsy6-fwupd-efi-1.8/libexec/fwupd/efi/fwupdx64.efi.signed cannot be found
```
