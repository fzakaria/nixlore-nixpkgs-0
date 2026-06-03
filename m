From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.4.4 -> 1.5.4
Date: Wed, 03 Jun 2026 21:11:16 +0000
Message-ID: <527683.c4616751017@nixpkgs.nixlore.dev>
In-Reply-To: <527683@nixpkgs.nixlore.dev>
References: <527683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527683#issuecomment-4616751017
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527683`
Commit: [`b5813678fe74fe9f9c2007c22573213564994597`](https://github.com/NixOS/nixpkgs/commit/b5813678fe74fe9f9c2007c22573213564994597) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5813678fe74fe9f9c2007c22573213564994597..pull/527683/head))
Merge: [`300a3adbef278e3c153027f3df272dd4944532ed`](https://github.com/NixOS/nixpkgs/commit/300a3adbef278e3c153027f3df272dd4944532ed)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26904908607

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
<pre>              __DATA_CONST/__mod_init_func addr=0x10ED304C8, size=0x00002DD0, fileOffset=0x0ED304C8, type=35
              __DATA_CONST/__const addr=0x10ED332A0, size=0x00563600, fileOffset=0x0ED332A0, type=0
              __DATA_CONST/__objc_imageinfo addr=0x10F2968A0, size=0x00000008, fileOffset=0x0F2968A0, type=0
              __DATA/__la_symbol_ptr addr=0x10F298000, size=0x00001B30, fileOffset=0x0F298000, type=28
              __DATA/__objc_selrefs addr=0x10F299B30, size=0x00000028, fileOffset=0x0F299B30, type=15
              __DATA/__objc_classrefs addr=0x10F299B58, size=0x00000020, fileOffset=0x0F299B58, type=23
              __DATA/__data addr=0x10F299B80, size=0x0001CF28, fileOffset=0x0F299B80, type=0
              __DATA/__thread_vars addr=0x10F2B6AA8, size=0x00000618, fileOffset=0x0F2B6AA8, type=42
              __DATA/_CTR0GR_ISIZE_FN addr=0x10F2B70C0, size=0x00000001, fileOffset=0x0F2B70C0, type=0
              __DATA/_CTOR0_ISIZE_FN addr=0x10F2B70C8, size=0x00000030, fileOffset=0x0F2B70C8, type=0
              __DATA/.dep-v0 addr=0x10F2B70F8, size=0x00005B41, fileOffset=0x0F2B70F8, type=0
              __DATA/__thread_data addr=0x10F2BCC40, size=0x00000178, fileOffset=0x0F2BCC40, type=44
              __DATA/__thread_bss addr=0x10F2BCDB8, size=0x00000960, fileOffset=0x00000000, type=43
              __DATA/__common addr=0x10F2BD780, size=0x00002EB1, fileOffset=0x00000000, type=26
              __DATA/__bss addr=0x10F2C0640, size=0x00094BC8, fileOffset=0x00000000, type=26
          ld: b(l) ARM64 branch out of range (-157616384 max is +/-128MB): from __ZN10gpui_macos6window13build_classes1_14__ctor_private17h7c769ece96bb6732E (0x10B22D5D0) to __ZN84_$LT$cocoa_foundation..foundation..macos..NSRect$u20$as$u20$objc..encode..Encode$GT$6encode17had28942d5a9a0c51E (0x101BDDB08) in &#x27;__ZN10gpui_macos6window13build_classes1_14__ctor_private17h7c769ece96bb6732E&#x27; from /nix/build/nix-9508-1079914854/source/target/aarch64-apple-darwin/release/deps/zed-feb9e7157542a56c.gpui_macos-b1aacc58875d2e91.gpui_macos.d174e0a417ad2b67-cgu.0.rcgu.o.rcgu.o for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `zed` (bin &quot;zed&quot;) due to 1 previous error</pre>
