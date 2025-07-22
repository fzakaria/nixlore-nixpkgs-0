From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nss_latest: 3.113 -> 3.114; firefox: 140.0.4 -> 141.0, 140.0 -> 140.1.0, 128.12.0 -> 128.13.0
Date: Tue, 22 Jul 2025 10:45:33 +0000
Message-ID: <427161.c3102191142@nixpkgs.nixlore.dev>
In-Reply-To: <427161@nixpkgs.nixlore.dev>
References: <427161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427161#issuecomment-3102191142
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get build error

```
error: builder for '/nix/store/1i4ixz0vprpyfyn8pfr45l6nvyj2198f-firefox-unwrapped-141.0.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o aom_high_subpixel_bilinear_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/aom_high_subpixel_bilinear_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o aom_subpixel_8t_ssse3.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/aom_subpixel_8t_ssse3.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o aom_subpixel_bilinear_ssse3.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/aom_subpixel_bilinear_ssse3.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o fwd_txfm_ssse3_x86_64.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/fwd_txfm_ssse3_x86_64.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o highbd_intrapred_asm_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/highbd_intrapred_asm_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o highbd_sad4d_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/highbd_sad4d_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o highbd_sad_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/highbd_sad_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o highbd_subpel_variance_impl_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/highbd_subpel_variance_impl_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o highbd_variance_impl_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/highbd_variance_impl_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o intrapred_asm_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/intrapred_asm_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o quantize_ssse3_x86_64.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/quantize_ssse3_x86_64.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o sad4d_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/sad4d_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o sad_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/sad_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o ssim_sse2_x86_64.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/ssim_sse2_x86_64.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o subpel_variance_ssse3.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/subpel_variance_ssse3.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o subtract_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/aom_dsp/x86/subtract_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o av1_quantize_ssse3_x86_64.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/av1/encoder/x86/av1_quantize_ssse3_x86_64.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o dct_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/av1/encoder/x86/dct_sse2.asm
       > /nix/store/ix19p823nza22h1sfxz0q882kgs4jilp-nasm-2.16.03/bin/nasm -o error_sse2.o -f elf64 -F dwarf -I/build/firefox-141.0/media/libaom/config/linux/x64/ -I./ -I/build/firefox-141.0/third_party/aom/   /build/firefox-141.0/third_party/aom/av1/encoder/x86/error_sse2.asm
       > make[3]: Leaving directory '/build/firefox-141.0/objdir/dom/bindings'
       > make[3]: Leaving directory '/build/firefox-141.0/objdir/media/libaom'
       > make[2]: Leaving directory '/build/firefox-141.0/objdir'
       > make[1]: *** [/build/firefox-141.0/config/recurse.mk:34: compile] Error 2
       > make[1]: Leaving directory '/build/firefox-141.0/objdir'
       > make: *** [/build/firefox-141.0/config/rules.mk:359: default] Error 2
       For full logs, run:
         nix log /nix/store/1i4ixz0vprpyfyn8pfr45l6nvyj2198f-firefox-unwrapped-141.0.drv
```
