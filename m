From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Sat, 04 Apr 2026 19:10:58 +0000
Message-ID: <502924.c4187600254@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4187600254
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch set from upstream grew from -14 to -21:

1. 2be6cf2e75d0: posix: Run tst-wordexp-reuse-mem test
2. 5c6fca0c62ce: resolv: Count records correctly (CVE-2026-4437)
3. dd9945c0ba40: resolv: Check hostname for validity (CVE-2026-4438)
4. 26953143787b: elf: parse /proc/self/maps as the last resort to find the gap for tst-link-map-contiguous-ldso
5. 02ffd413cf83: elf: Use dl-symbol-redir-ifunc.h instead _dl_strlen
6. 60cabd0464c6: riscv: Resolve calls to memcpy using memcpy-generic in early startup
7. ce1013a197eb: tests: fix tst-rseq with Linux 7.0

I successfully built and ran `nixosTests.simple`.
