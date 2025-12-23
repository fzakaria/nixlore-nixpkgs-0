From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc4: change src.repo to reflect rename
Date: Tue, 23 Dec 2025 02:58:11 +0000
Message-ID: <471650.c3684873834@nixpkgs.nixlore.dev>
In-Reply-To: <471650@nixpkgs.nixlore.dev>
References: <471650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471650#issuecomment-3684873834
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #471650
- Attribute: `cvc4`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).cvc4.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/mkxmkbk9jlx8jlkl6kqdg0q7wl6hbn26-source.drv
building '/nix/store/mkxmkbk9jlx8jlkl6kqdg0q7wl6hbn26-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/cvc4/cvc4-archived/archive/1.8.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  7377k   0  7377k   0     0  4171k     0  --:--:--  0:00:01 --:--:--  6189k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).cvc4'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/drat.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_arrays.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_bv.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_bv_bitblast.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_bv_rewrites.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_real.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_int.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/cvc4/th_lira.plf
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/man1/cvc4.1
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/man5/cvc4.5
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/man3/libcvc4.3
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/man3/libcvc4parser.3
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/man3/options.3cvc
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/man3/SmtEngine.3cvc
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4.so.7
cvc4> -- Set non-toolchain portion of runtime path of "/nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4.so.7" to "/nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib"
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4.so
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/api/cvc4cpp.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/api/cvc4cppkind.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/base/configuration.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/base/exception.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/base/listener.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/base/modal_exception.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/context/cdhashmap_forward.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/context/cdhashset_forward.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/context/cdinsert_hashmap_forward.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/context/cdlist_forward.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/cvc4.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/cvc4_public.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/cvc4parser_public.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/array.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/array_store_all.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/ascription_type.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/datatype.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/emptyset.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/expr_iomanip.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/expr_sequence.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/record.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/symbol_table.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/type.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/uninterpreted_constant.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/variable_type_map.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/expr.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/kind.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/expr/expr_manager.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/options/language.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/options/option_exception.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/options/options.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/options/printer_modes.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/options/set_language.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/parser/input.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/parser/parser.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/parser/parser_builder.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/parser/parser_exception.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/parser/parse_op.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/printer/sygus_print_callback.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/proof/unsat_core.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/smt/command.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/smt/logic_exception.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/smt/smt_engine.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/theory/logic_info.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/theory/theory_id.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/abstract_value.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/bitvector.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/bool.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/cardinality.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/divisible.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/gmp_util.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/hash.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/integer_cln_imp.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/integer_gmp_imp.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/maybe.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/proof.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/rational_cln_imp.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/rational_gmp_imp.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/regexp.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/resource_manager.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/result.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/sexpr.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/statistics.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/string.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/tuple.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/unsafe_interrupt_exception.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/floatingpoint.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/integer.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/include/cvc4/util/rational.h
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4parser.so.7
cvc4> -- Set non-toolchain portion of runtime path of "/nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4parser.so.7" to "/nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib"
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4parser.so
cvc4> -- Installing: /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/bin/cvc4
cvc4> -- Set non-toolchain portion of runtime path of "/nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/bin/cvc4" to "/nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib"
cvc4> Running phase: fixupPhase
cvc4> shrinking RPATHs of ELF executables and libraries in /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8
cvc4> shrinking /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4.so.7
cvc4> shrinking /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib/libcvc4parser.so.7
cvc4> shrinking /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/bin/cvc4
cvc4> checking for references to /build/ in /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8...
cvc4> gzipping man pages under /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/share/man/
cvc4> patching script interpreter paths in /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8
cvc4> stripping (with command strip and flags -S -p) in  /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/lib /nix/store/9irdqjpwnf9k3v81y1g7pk2rfb1bw2xm-cvc4-1.8/bin
```
