From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Thu, 07 May 2026 10:34:27 +0000
Message-ID: <517400.c4396349572@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#issuecomment-4396349572
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ty`

Hmmmm:
```
❯ ldd /nix/store/pahd6wdk59ppi6m6pvn28xls8aislh5f-ty-0.0.34/bin/ty
        linux-vdso.so.1 (0x00007e808cd25000)
        libgcc_s.so.1 => /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib/libgcc_s.so.1 (0x00007e808b4bb000)
        libm.so.6 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libm.so.6 (0x00007e808b3c3000)
        libc.so.6 => /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6 (0x00007e808b1b8000)
        /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/ld-linux-x86-64.so.2 => /nix/store/pdwlyjkmc6icc0wb5gaw08m9ynqrg683-glibc-2.40-218/lib64/ld-linux-x86-64.so.2 (0x00007e808cd27000)
```
(on `x86_64-linux`, master branch)
