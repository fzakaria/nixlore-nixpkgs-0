From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-pam 1.17.1
Date: Sat, 06 Sep 2025 04:44:21 +0000
Message-ID: <440546.c3260639570@nixpkgs.nixlore.dev>
In-Reply-To: <440546@nixpkgs.nixlore.dev>
References: <440546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440546#issuecomment-3260639570
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chaotic-cx/nyx/issues/1178 let's change to linuxPackages_cachyos-gcc. linux_cachyos was renamed to linuxPackages_cachyos-gcc:
https://t.me/chaotic_nyx_sac/26233
linux_cachyos-lto is the new linux_cachyos. It should work equally to everyone, except if you use ZFS. To use the old kernel move from linuxPackages_cachyos to linuxPackages_cachyos-gcc. NOTE: -lto was not deleted, use it to enforce the desired kernel.
