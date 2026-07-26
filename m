From: "gbr-ufs" <gbr-ufs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 152.0.6-1 -> 153.0-3
Date: Sun, 26 Jul 2026 03:02:25 +0000
Message-ID: <545227.c5081725500@nixpkgs.nixlore.dev>
In-Reply-To: <545227@nixpkgs.nixlore.dev>
References: <545227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545227#issuecomment-5081725500
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545227`
Commit: `61fec0f154a60510c1326cc83d7c6cd5f26de4b5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- librewolf-unwrapped
- librewolf-unwrapped.debug

---

Error logs: `x86_64-linux`

librewolf-unwrapped
<pre>/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o highbd_sad_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/highbd_sad_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o highbd_subpel_variance_impl_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/highbd_subpel_variance_impl_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o highbd_variance_impl_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/highbd_variance_impl_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o intrapred_asm_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/intrapred_asm_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o quantize_ssse3_x86_64.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/quantize_ssse3_x86_64.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o sad4d_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/sad4d_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o sad_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/sad_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o ssim_sse2_x86_64.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/ssim_sse2_x86_64.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o subpel_variance_ssse3.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/subpel_variance_ssse3.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o subtract_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/aom_dsp/x86/subtract_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o av1_quantize_ssse3_x86_64.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/av1/encoder/x86/av1_quantize_ssse3_x86_64.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o dct_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/av1/encoder/x86/dct_sse2.asm
/nix/store/w4rp1562cmis4h0g6ypyj7f67shqa5s9-nasm-3.02/bin/nasm -o error_sse2.o -f elf64 -I/build/firefox-153.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-153.0/third_party/aom/   /build/firefox-153.0/third_party/aom/av1/encoder/x86/error_sse2.asm
make[3]: Leaving directory &#x27;/build/firefox-153.0/objdir/media/libaom&#x27;
make[3]: Leaving directory &#x27;/build/firefox-153.0/objdir/devtools/shared/heapsnapshot&#x27;
make[3]: Leaving directory &#x27;/build/firefox-153.0/objdir/docshell/base&#x27;
make[2]: Leaving directory &#x27;/build/firefox-153.0/objdir&#x27;
make[1]: *** [/build/firefox-153.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory &#x27;/build/firefox-153.0/objdir&#x27;
make: *** [/build/firefox-153.0/config/rules.mk:357: default] Error 2</pre>
