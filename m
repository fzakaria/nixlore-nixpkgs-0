From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.137.0 -> 0.139.0
Date: Tue, 09 Jun 2026 09:29:27 +0000
Message-ID: <529828.c4658382504@nixpkgs.nixlore.dev>
In-Reply-To: <529828@nixpkgs.nixlore.dev>
References: <529828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529828#issuecomment-4658382504
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529828`
Commit: `a0639ad5ee3630133fd86dc925222ab3e11db039`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- codex
- t3code

---

codex
<pre>              __TEXT/__ustring addr=0x10C63B736, size=0x00001722, fileOffset=0x0C63B736, type=16
              __TEXT/__unwind_info addr=0x10C63CE58, size=0x00374A88, fileOffset=0x0C63CE58, type=22
              __TEXT/__eh_frame addr=0x10C9B18E0, size=0x014A8DA8, fileOffset=0x0C9B18E0, type=19
              __DATA_CONST/__got addr=0x10DE5C000, size=0x000015C0, fileOffset=0x0DE5C000, type=31
              __DATA_CONST/__const addr=0x10DE5D5C0, size=0x00543850, fileOffset=0x0DE5D5C0, type=0
              __DATA_CONST/__objc_imageinfo addr=0x10E3A0E10, size=0x00000008, fileOffset=0x0E3A0E10, type=0
              __DATA/__objc_selrefs addr=0x10E3A4000, size=0x00000028, fileOffset=0x0E3A4000, type=15
              __DATA/__objc_classrefs addr=0x10E3A4028, size=0x00000020, fileOffset=0x0E3A4028, type=23
              __DATA/__data addr=0x10E3A8000, size=0x000473B0, fileOffset=0x0E3A8000, type=0
              __DATA/.dep-v0 addr=0x10E3EF3B0, size=0x00004370, fileOffset=0x0E3EF3B0, type=0
              __DATA/__thread_vars addr=0x10E3F3720, size=0x00000798, fileOffset=0x0E3F3720, type=42
              __DATA/__thread_data addr=0x10E3F3EB8, size=0x00000170, fileOffset=0x0E3F3EB8, type=44
              __DATA/__thread_bss addr=0x10E3F4028, size=0x00000758, fileOffset=0x00000000, type=43
              __DATA/__bss addr=0x10E3F4780, size=0x00027E18, fileOffset=0x00000000, type=26
              __DATA/__common addr=0x10E41C600, size=0x0001BAD0, fileOffset=0x00000000, type=26
          ld: b(l) ARM64 branch out of range (134483256 max is +/-128MB): from __ZNK4rust10cxxbridge16StringcvNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEEEv (0x1025B106C) to __Znwm (0x10A5F1E08) in &#x27;__ZNK4rust10cxxbridge16StringcvNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEEEv&#x27; from /nix/var/nix/builds/nix-20145-1711793045/source/codex-rs/target/aarch64-apple-darwin/release/deps/libcxx-63c4a431d8f942b7.rlib(c16f17691ff6f04b-cxx.o) for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `codex-cli` (bin &quot;codex&quot;) due to 1 previous error</pre>
