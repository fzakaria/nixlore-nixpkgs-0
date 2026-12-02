From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2026-03-24 -> 0-unstable-2026-11-26
Date: Wed, 02 Dec 2026 20:27:46 +0000
Message-ID: <596413.c7357773307@nixpkgs.nixlore.dev>
In-Reply-To: <596413@nixpkgs.nixlore.dev>
References: <596413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596413#issuecomment-7357773307
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ cat result-dev/lib/pkgconfig/canokey-qemu.pc
prefix=/nix/store/20x9bxbavps4hwxnkj7qj3lvw75gpi3v-canokey-qemu-0-unstable-2026-11-26
libdir=/nix/store/20x9bxbavps4hwxnkj7qj3lvw75gpi3v-canokey-qemu-0-unstable-2026-11-26/lib
includedir=/nix/store/pdrjp3ywcj5q5jpqvlnvsapb6k392mqg-canokey-qemu-0-unstable-2026-11-26-dev/include

Name: libcanokey-qemu
Description: CanoKey lib for QEMU
Version: 1
Libs: -L${libdir} -lcanokey-qemu
Cflags: -I${includedir}
```
