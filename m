From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.4.4 -> 1.5.4
Date: Sat, 06 Jun 2026 09:04:48 +0000
Message-ID: <527683.c4638052343@nixpkgs.nixlore.dev>
In-Reply-To: <527683@nixpkgs.nixlore.dev>
References: <527683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527683#issuecomment-4638052343
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527683`
Commit: [`c0dde116d318d3ff936895af79d7a2ba922e08a5`](https://github.com/NixOS/nixpkgs/commit/c0dde116d318d3ff936895af79d7a2ba922e08a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0dde116d318d3ff936895af79d7a2ba922e08a5..pull/527683/head))
Merge: [`9b20a2cda67b711255adc182151967cf026e8827`](https://github.com/NixOS/nixpkgs/commit/9b20a2cda67b711255adc182151967cf026e8827)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/27054922231

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zed-editor
- zed-editor-fhs

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zed-editor

---

zed-editor
<pre>              __DATA_CONST/__mod_init_func addr=0x10ED384C8, size=0x00002DD0, fileOffset=0x0ED384C8, type=35
              __DATA_CONST/__const addr=0x10ED3B2A0, size=0x005638F0, fileOffset=0x0ED3B2A0, type=0
              __DATA_CONST/__objc_imageinfo addr=0x10F29EB90, size=0x00000008, fileOffset=0x0F29EB90, type=0
              __DATA/__la_symbol_ptr addr=0x10F2A0000, size=0x00001B30, fileOffset=0x0F2A0000, type=28
              __DATA/__objc_selrefs addr=0x10F2A1B30, size=0x00000028, fileOffset=0x0F2A1B30, type=15
              __DATA/__objc_classrefs addr=0x10F2A1B58, size=0x00000020, fileOffset=0x0F2A1B58, type=23
              __DATA/__data addr=0x10F2A1B80, size=0x0001CF28, fileOffset=0x0F2A1B80, type=0
              __DATA/__thread_vars addr=0x10F2BEAA8, size=0x00000618, fileOffset=0x0F2BEAA8, type=42
              __DATA/_CTR0GR_ISIZE_FN addr=0x10F2BF0C0, size=0x00000001, fileOffset=0x0F2BF0C0, type=0
              __DATA/_CTOR0_ISIZE_FN addr=0x10F2BF0C8, size=0x00000030, fileOffset=0x0F2BF0C8, type=0
              __DATA/.dep-v0 addr=0x10F2BF0F8, size=0x00005B41, fileOffset=0x0F2BF0F8, type=0
              __DATA/__thread_data addr=0x10F2C4C40, size=0x00000178, fileOffset=0x0F2C4C40, type=44
              __DATA/__thread_bss addr=0x10F2C4DB8, size=0x00000960, fileOffset=0x00000000, type=43
              __DATA/__common addr=0x10F2C5780, size=0x00002EB1, fileOffset=0x00000000, type=26
              __DATA/__bss addr=0x10F2C8640, size=0x00094BC8, fileOffset=0x00000000, type=26
          ld: b(l) ARM64 branch out of range (-157637180 max is +/-128MB): from __ZN10gpui_macos6window13build_classes1_14__ctor_private17h7c769ece96bb6732E (0x10B234EB4) to __ZN84_$LT$cocoa_foundation..foundation..macos..NSRect$u20$as$u20$objc..encode..Encode$GT$6encode17had28942d5a9a0c51E (0x101BE02B0) in &#x27;__ZN10gpui_macos6window13build_classes1_14__ctor_private17h7c769ece96bb6732E&#x27; from /nix/build/nix-5686-3990215975/source/target/aarch64-apple-darwin/release/deps/zed-a25ab0d2e72d9f90.gpui_macos-b1aacc58875d2e91.gpui_macos.d174e0a417ad2b67-cgu.0.rcgu.o.rcgu.o for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `zed` (bin &quot;zed&quot;) due to 1 previous error</pre>
