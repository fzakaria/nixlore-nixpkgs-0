From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_ieee1275: init at 2.12
Date: Sun, 14 Sep 2025 23:07:24 +0000
Message-ID: <442701.c3290010184@nixpkgs.nixlore.dev>
In-Reply-To: <442701@nixpkgs.nixlore.dev>
References: <442701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442701#issuecomment-3290010184
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to get an installer test working for this, but qemu doesn't seem to have built-in support for IEEE-1275 booting when emulating x86, only for POWER and SPARC platforms. Makes sense I guess…

I got [openbios/openfirmware](https://github.com/openbios/openfirmware) to boot in qemu, but the ROM doesn't seem to have any setup for automatically booting a disk… It's *probably* possible to get this tested (worst case, by emulating a POWER machine instead of a same-arch one)…

When my POWER machine is less busy again, I'll see if I can get that installer test running on a platform where qemu will emulate IEEE-1275… It'll be atrociously slow, but *oh well*.

Edit: In case anyone's interested in the test, WIP: https://github.com/OPNA2608/nixpkgs/tree/init/grub2_ieee1275-nixosTests
