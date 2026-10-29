From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: use system aws-lc and sqlite
Date: Thu, 29 Oct 2026 21:34:03 +0000
Message-ID: <580564.c6508850570@nixpkgs.nixlore.dev>
In-Reply-To: <580564@nixpkgs.nixlore.dev>
References: <580564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580564#issuecomment-6508850570
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ldd result/bin/moonshine
	linux-vdso.so.1 (0x00007a00c8118000)
	libopus.so.0 => /nix/store/zllvn25rjq0xcbaxigy1w3qycd5nf4y6-libopus-1.6.1/lib/libopus.so.0 (0x00007a00c8099000)
	libevdev.so.2 => /nix/store/6vfgdp14f9w4biy319izarhj03a6k3rr-libevdev-1.13.6/lib/libevdev.so.2 (0x00007a00c807a000)
	libstdc++.so.6 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x00007a00c6200000)
	libgbm.so.1 => /nix/store/b1l7xgbsd30sxxyg4ky013j2y4m4xrww-mesa-libgbm-26.1.3/lib/libgbm.so.1 (0x00007a00c8071000)
	libwayland-client.so.0 => /nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib/libwayland-client.so.0 (0x00007a00c805c000)
	libm.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libm.so.6 (0x00007a00c64df000)
	libxkbcommon.so.0 => /nix/store/mp9krn4yrm1hwh657y1aa2jv0x97fbin-libxkbcommon-1.13.2/lib/libxkbcommon.so.0 (0x00007a00c7ffb000)
	libcrypto.so => /nix/store/9n8r19wpgq70vv1kwll66k2m0hvs02y4-aws-lc-5.12.0/lib/libcrypto.so (0x00007a00c5c00000)
	libgcc_s.so.1 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x00007a00c7fcb000)
	libc.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 (0x00007a00c5800000)
	/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007a00c811a000)
	libdrm.so.2 => /nix/store/f5bymphw4ci3j34w3iw63v32pqpkxkjf-libdrm-2.4.134/lib/libdrm.so.2 (0x00007a00c7fb3000)
	libffi.so.8 => /nix/store/pfds9zw10xksh0zr7qplqg1lj9avs2gz-libffi-3.8.0/lib/libffi.so.8 (0x00007a00c7f9a000)
```

aws-lc is linked but not sqlite?
