From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riscv-pk: 1.0.0-unstable-2024-10-09 -> 1.0.0-unstable-2025-09-19
Date: Sun, 11 Oct 2026 12:47:06 +0000
Message-ID: <572799.c6109175251@nixpkgs.nixlore.dev>
In-Reply-To: <572799@nixpkgs.nixlore.dev>
References: <572799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572799#issuecomment-6109175251
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572799 --package riscv-pk`
Commit: `5650049db54db13034957d11583eb39312fb6356`

---
### `riscv64-linux`

  :x: 1 package failed to build:

- riscv-pk

---

riscv-pk
<pre>mkdir //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19/include
mkdir //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19/include/riscv-pk
for file in ../pk/boot.h ../pk/elf.h ../pk/file.h ../pk/frontend.h ../pk/mmap.h ../pk/pk.h ../pk/syscall.h ../pk/usermem.h ../bbl/bbl.h ../softfloat/internals.h ../softfloat/opts-GCC.h ../softfloat/platform.h ../softfloat/primitives.h ../softfloat/primitiveTypes.h ../softfloat/softfloat.h ../softfloat/softfloat_types.h ../softfloat/specialize.h  ../machine/atomic.h ../machine/bits.h ../machine/fdt.h ../machine/emulation.h ../machine/encoding.h ../machine/fp_emulation.h ../machine/htif.h ../machine/mcall.h ../machine/mtrap.h ../machine/uart.h ../machine/uart16550.h ../machine/uart_litex.h ../machine/finisher.h ../machine/unprivileged_memory.h ../machine/vm.h ; \
  do \
    /nix/store/v3yy9qpx69i2g42f9rp24vs7sdxxzyfp-coreutils-9.11/bin/install -c -m 644 $file //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19//include/riscv-pk; \
  done
../scripts/mk-install-dirs.sh //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19//lib/riscv-pk
mkdir //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19/lib
mkdir //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19/lib/riscv-pk
for file in libpk.a libbbl.a libsoftfloat.a libdummy_payload.a libmachine.a libutil.a; \
  do \
    /nix/store/v3yy9qpx69i2g42f9rp24vs7sdxxzyfp-coreutils-9.11/bin/install -c -m 644 $file //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19//lib/riscv-pk; \
  done
../scripts/mk-install-dirs.sh //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19//bin
mkdir //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19/bin
for file in  pk  bbl   dummy_payload  ; \
  do \
    /nix/store/v3yy9qpx69i2g42f9rp24vs7sdxxzyfp-coreutils-9.11/bin/install -c -m 755 $file //nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19//bin; \
  done
mv: target &#x27;/nix/store/fpiw7wqqjhdnljx257znrl17lkxh3jjf-riscv-pk-1.0.0-unstable-2025-09-19/.cleanup&#x27;: No such file or directory</pre>
