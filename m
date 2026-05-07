From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Thu, 07 May 2026 17:02:03 +0000
Message-ID: <517400.c4399248733@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#issuecomment-4399248733
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage what about `ty` from this branch?

All good!
```
❯ ldd /nix/store/cphy2br52ifl1dx04lvdvlgrv361w749-ty-0.0.34/bin/ty
        linux-vdso.so.1 (0x00007833ac3cf000)
        libjemalloc.so.2 => /nix/store/fpf6nabl7s37fxyx4f27mmnxcwazbbrj-jemalloc-5.3.0-unstable-2025-09-12/lib/libjemalloc.so.2 (0x00007833aaa77000)
        libgcc_s.so.1 => /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007833aaa4a000)
        libm.so.6 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6 (0x00007833aa952000)
        libc.so.6 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6 (0x00007833aa745000)
        libstdc++.so.6 => /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib/libstdc++.so.6 (0x00007833aa4c3000)
        libpthread.so.0 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libpthread.so.0 (0x00007833aa4be000)
        /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/ld-linux-x86-64.so.2 => /nix/store/pdwlyjkmc6icc0wb5gaw08m9ynqrg683-glibc-2.40-218/lib64/ld-linux-x86-64.so.2 (0x00007833ac3d1000)
```
