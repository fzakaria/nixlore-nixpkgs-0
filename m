From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: fix build with system aws-lc
Date: Sun, 08 Nov 2026 03:24:25 +0000
Message-ID: <584800.r5816388132@nixpkgs.nixlore.dev>
In-Reply-To: <584800@nixpkgs.nixlore.dev>
References: <584800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584800#pullrequestreview-5816388132
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] builds
- [x] ldd shows aws-lc
```
❯ ldd result/bin/*
        linux-vdso.so.1 (0x000073fa6addd000)
        libcrypto-awslc.so.1 => /nix/store/57mlpv4xradz30hx6g0wplma1qznb816-aws-lc-5.12.0/lib/libcrypto-awslc.so.1 (0x000073fa69e00000)
        libgcc_s.so.1 => /nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000073fa6a3d2000)
        libm.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libm.so.6 (0x000073fa6a2b1000)
        libc.so.6 => /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6 (0x000073fa69a00000)
        /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000073fa6addf000)
```
- [x] runs post-build

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
