From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] femtolisp: 0-unstable-2024-06-18 -> 0-unstable-2025-12-18
Date: Tue, 23 Dec 2025 02:30:02 +0000
Message-ID: <472251.c3684825477@nixpkgs.nixlore.dev>
In-Reply-To: <472251@nixpkgs.nixlore.dev>
References: <472251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472251#issuecomment-3684825477
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472251
- Attribute: `femtolisp`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).femtolisp.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/l4d9yp37j2dmkiyqym58cvzyh9pw3fnr-source.drv
building '/nix/store/l4d9yp37j2dmkiyqym58cvzyh9pw3fnr-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://git.sr.ht/~ft/femtolisp/archive/08f9a4fda14ceb9b1d5879b6631dca02ba818401.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100   313 100   313   0     0   623     0  --:--:-- --:--:-- --:--:--   624
source> 100 482799   0 482799   0     0 377787     0  --:--:--  0:00:01 --:--:--  1022k
source> unpacking source archive /build/08f9a4fda14ceb9b1d5879b6631dca02ba818401.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).femtolisp'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
femtolisp> Found ninja-1.13.1 at /nix/store/nib1r4k4cqph7zjjnbfc1d6cbg11qr76-ninja-1.13.1/bin/ninja
femtolisp> Running phase: buildPhase
femtolisp> build flags: -j24
femtolisp> [1/90] Generating ops with a custom command (wrapped by meson to capture output)
femtolisp> [2/90] Compiling C object libcommon.a.p/src_nan.c.o
femtolisp> [3/90] Compiling C object libmp.a.p/3rd_mp_mpcmp.c.o
femtolisp> [4/90] Compiling C object libmp.a.p/3rd_mp_mpadd.c.o
femtolisp> [5/90] Compiling C object libmp.a.p/3rd_mp_mpinvert.c.o
femtolisp> [6/90] Generating builtins with a custom command (wrapped by meson to capture output)
femtolisp> [7/90] Compiling C object libmp.a.p/3rd_mp_betomp.c.o
femtolisp> [8/90] Compiling C object libpcg.a.p/3rd_pcg-c_pcg-advance-8.c.o
femtolisp> [9/90] Compiling C object libpcg.a.p/3rd_pcg-c_pcg-advance-64.c.o
femtolisp> [10/90] Compiling C object lzpack.p/tools_lzpack.c.o
femtolisp> [11/90] Compiling C object libpcg.a.p/3rd_pcg-c_pcg-advance-32.c.o
femtolisp> [12/90] Compiling C object libpcg.a.p/3rd_pcg-c_pcg-advance-16.c.o
femtolisp> [13/90] Compiling C object libmp.a.p/3rd_mp_mpdigdiv.c.o
femtolisp> [14/90] Compiling C object libmp.a.p/3rd_mp_mpextendedgcd.c.o
femtolisp> [15/90] Compiling C object libbrieflz.a.p/3rd_brieflz_depacks.c.o
femtolisp> [16/90] Compiling C object lzpack.p/3rd_brieflz_depacks.c.o
femtolisp> [17/90] Compiling C object libpcg.a.p/3rd_pcg-c_pcg32x2.c.o
femtolisp> [18/90] Compiling C object libmp.a.p/3rd_mp_mpexp.c.o
femtolisp> [19/90] Compiling C object libmp.a.p/3rd_mp_mpaux.c.o
femtolisp> [20/90] Compiling C object libmp.a.p/3rd_mp_mpdiv.c.o
femtolisp> [21/90] Compiling C object libmp.a.p/3rd_mp_mpleft.c.o
femtolisp> [22/90] Compiling C object libmp.a.p/3rd_mp_mpmod.c.o
femtolisp> [23/90] Compiling C object libmp.a.p/3rd_mp_mpnrand.c.o
femtolisp> [24/90] Compiling C object libmp.a.p/3rd_mp_mptobe.c.o
femtolisp> [25/90] Compiling C object libmp.a.p/3rd_mp_mprand.c.o
femtolisp> [26/90] Compiling C object libmp.a.p/3rd_mp_mpsub.c.o
femtolisp> [27/90] Compiling C object libmp.a.p/3rd_mp_mptoui.c.o
femtolisp> [28/90] Compiling C object libmp.a.p/3rd_mp_mpmodop.c.o
femtolisp> [29/90] Compiling C object libmp.a.p/3rd_mp_mptober.c.o
femtolisp> [30/90] Compiling C object libmp.a.p/3rd_mp_mptoi.c.o
femtolisp> [31/90] Linking static target libcommon.a
femtolisp> [32/90] Compiling C object libmp.a.p/3rd_mp_mpright.c.o
femtolisp> [33/90] Compiling C object libmp.a.p/3rd_mp_mpmul.c.o
femtolisp> [34/90] Compiling C object libmp.a.p/3rd_mp_mplogic.c.o
femtolisp> [35/90] Compiling C object libmp.a.p/3rd_mp_mptouv.c.o
femtolisp> [36/90] Compiling C object libmp.a.p/3rd_mp_mptov.c.o
femtolisp> [37/90] Compiling C object libmp.a.p/3rd_mp_mptod.c.o
femtolisp> [38/90] Compiling C object libmp.a.p/3rd_mp_mpfmt.c.o
femtolisp> [39/90] Compiling C object libmp.a.p/3rd_mp_mpveccmp.c.o
femtolisp> [40/90] Compiling C object libmp.a.p/3rd_mp_mpvecadd.c.o
femtolisp> [41/90] Compiling C object libmp.a.p/3rd_mp_mpvecsub.c.o
femtolisp> [42/90] Compiling C object libmp.a.p/3rd_mp_mpvectscmp.c.o
femtolisp> [43/90] Compiling C object libmp.a.p/3rd_mp_mpvecdigmuladd.c.o
femtolisp> [44/90] Compiling C object libmp.a.p/3rd_mp_u16.c.o
femtolisp> [45/90] Compiling C object libutf.a.p/3rd_utf_rune.c.o
femtolisp> [46/90] Compiling C object libutf.a.p/3rd_utf_utfnlen.c.o
femtolisp> [47/90] Compiling C object libutf.a.p/3rd_utf_runetotype.c.o
femtolisp> [48/90] Compiling C object libutf.a.p/3rd_utf_runeistype.c.o
femtolisp> [49/90] Compiling C object libmp.a.p/3rd_mp_strtomp.c.o
femtolisp> [50/90] Linking static target libmp.a
femtolisp> [51/90] Compiling C object libbrieflz.a.p/3rd_brieflz_brieflz.c.o
femtolisp> [52/90] Compiling C object libpcg.a.p/3rd_pcg-c_pcg-rngs-64.c.o
femtolisp> [53/90] Linking static target libbrieflz.a
femtolisp> [54/90] Linking static target libpcg.a
femtolisp> [55/90] Compiling C object lzpack.p/3rd_brieflz_brieflz.c.o
femtolisp> [56/90] Compiling C object libutf.a.p/3rd_utf_runebreak.c.o
femtolisp> [57/90] Compiling C object libutf.a.p/3rd_utf_runenorm.c.o
femtolisp> [58/90] Linking static target libutf.a
femtolisp> [59/90] Linking target lzpack
femtolisp> [60/90] Generating boot with a custom command (wrapped by meson to capture output)
femtolisp> [61/90] Compiling C object sl.p/3rd_wcwidth.c.o
femtolisp> [62/90] Compiling C object sl.p/src_opcodes.c.o
femtolisp> [63/90] Compiling C object sl.p/src_bitvector.c.o
femtolisp> [64/90] Compiling C object sl.p/3rd_tbl.c.o
femtolisp> [65/90] Compiling C object sl.p/src_hashing.c.o
femtolisp> [66/90] Compiling C object sl.p/src_slmain.c.o
femtolisp> [67/90] Compiling C object sl.p/3rd_iswprint.c.o
femtolisp> [68/90] Compiling C object sl.p/src_htable.c.o
femtolisp> [69/90] Compiling C object sl.p/src_compress.c.o
femtolisp> [70/90] Compiling C object sl.p/src_equalhash.c.o
femtolisp> [71/90] Compiling C object sl.p/src_random.c.o
femtolisp> [72/90] Compiling C object sl.p/src_slmath.c.o
femtolisp> [73/90] Compiling C object sl.p/src_ptrhash.c.o
femtolisp> [74/90] Compiling C object sl.p/3rd_fn.c.o
femtolisp> [75/90] Compiling C object sl.p/src_operators.c.o
femtolisp> [76/90] Compiling C object sl.p/src_types.c.o
femtolisp> [77/90] Compiling C object sl.p/src_equal.c.o
femtolisp> [78/90] Compiling C object sl.p/src_builtins.c.o
femtolisp> [79/90] Compiling C object sl.p/src_str.c.o
femtolisp> [80/90] Compiling C object sl.p/3rd_spooky.c.o
femtolisp> [81/90] Compiling C object sl.p/src_table.c.o
femtolisp> [82/90] Compiling C object sl.p/src_posix_sys.c.o
femtolisp> [83/90] Compiling C object sl.p/src_io.c.o
femtolisp> [84/90] Compiling C object sl.p/src_utf8.c.o
femtolisp> [85/90] Compiling C object sl.p/src_ios.c.o
femtolisp> [86/90] Compiling C object sl.p/src_read.c.o
femtolisp> [87/90] Compiling C object sl.p/src_print.c.o
femtolisp> [88/90] Compiling C object sl.p/src_cvalues.c.o
femtolisp> [89/90] Compiling C object sl.p/src_sl.c.o
femtolisp> [90/90] Linking target sl
femtolisp> Running phase: installPhase
femtolisp> Running phase: fixupPhase
femtolisp> shrinking RPATHs of ELF executables and libraries in /nix/store/2i4jnhmkj001lixzl2wdx97ha2ywlrw3-femtolisp-0-unstable-2025-12-18
femtolisp> shrinking /nix/store/2i4jnhmkj001lixzl2wdx97ha2ywlrw3-femtolisp-0-unstable-2025-12-18/bin/sl
femtolisp> checking for references to /build/ in /nix/store/2i4jnhmkj001lixzl2wdx97ha2ywlrw3-femtolisp-0-unstable-2025-12-18...
femtolisp> patching script interpreter paths in /nix/store/2i4jnhmkj001lixzl2wdx97ha2ywlrw3-femtolisp-0-unstable-2025-12-18
femtolisp> stripping (with command strip and flags -S -p) in  /nix/store/2i4jnhmkj001lixzl2wdx97ha2ywlrw3-femtolisp-0-unstable-2025-12-18/bin
```
