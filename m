From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: drop
Date: Sat, 17 Oct 2026 08:41:16 +0000
Message-ID: <575167.c6231860608@nixpkgs.nixlore.dev>
In-Reply-To: <575167@nixpkgs.nixlore.dev>
References: <575167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575167#issuecomment-6231860608
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `aarch64-linux` builds
- `x86_64-linux` indeed links libressl now

`ldd`
```
ldd /nix/store/pw1flz3b52n9z3hlf3pzlr3bqsbmjgxx-s6-networking-2.8.0.1/lib/libstls.so
	linux-vdso.so.1 (0x00007f9c5b8e8000)
	libskarnet.so.2.15 => /nix/store/6afsz348k9cp2b80msx6rq5rxygnnljh-skalibs-2.15.1.0/lib/libskarnet.so.2.15 (0x00007f9c5b890000)
	libtls.so.33 => /nix/store/zh8w1qspslm2h6n2hkwrh711ngy69zq6-libressl-4.3.2/lib/libtls.so.33 (0x00007f9c5b878000)
	libssl.so.60 => /nix/store/zh8w1qspslm2h6n2hkwrh711ngy69zq6-libressl-4.3.2/lib/libssl.so.60 (0x00007f9c5b809000)
	libcrypto.so.57 => /nix/store/zh8w1qspslm2h6n2hkwrh711ngy69zq6-libressl-4.3.2/lib/libcrypto.so.57 (0x00007f9c5b5f4000)
	libpthread.so.0 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libpthread.so.0 (0x00007f9c5b5ef000)
	libc.so.6 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/libc.so.6 (0x00007f9c5b3d6000)
	librt.so.1 => /nix/store/h4wfwic161kxrr74jlzla5lsm28hgary-glibc-2.44-25/lib/librt.so.1 (0x00007f9c5b3d1000)
	/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x00007f9c5b8ea000)
```
