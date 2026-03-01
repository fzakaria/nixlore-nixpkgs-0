From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: use sdl3 directly; fix Darwin build
Date: Sun, 01 Mar 2026 22:33:45 +0000
Message-ID: <495586.c3981186305@nixpkgs.nixlore.dev>
In-Reply-To: <495586@nixpkgs.nixlore.dev>
References: <495586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495586#issuecomment-3981186305
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495586`
Commit: [`4240d36f856782006d2f1a55fc39020f2604caee`](https://github.com/NixOS/nixpkgs/commit/4240d36f856782006d2f1a55fc39020f2604caee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4240d36f856782006d2f1a55fc39020f2604caee..pull/495586/head))
Merge: [`cdb77ed5a56a81c1e305d1a0f5beb485f71368c6`](https://github.com/NixOS/nixpkgs/commit/cdb77ed5a56a81c1e305d1a0f5beb485f71368c6)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/22551634464

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mame
- mame-tools (mame-tools.tools, mame.tools)
- tochd
- tochd.dist

---

Error logs: `x86_64-linux`

mame
<pre>Compiling src/lib/formats/vdk_dsk.cpp...
Compiling src/lib/formats/vector06_dsk.cpp...
Compiling src/lib/formats/vg5k_cas.cpp...
Compiling src/lib/formats/vgi_dsk.cpp...
Compiling src/lib/formats/victor9k_dsk.cpp...
Compiling src/lib/formats/vt_cas.cpp...
Compiling src/lib/formats/vt_dsk.cpp...
Compiling src/lib/formats/wavfile.cpp...
Compiling src/lib/formats/wd177x_dsk.cpp...
Compiling src/lib/formats/wren_dsk.cpp...
../../../../../src/lib/formats/wavfile.cpp: In function &#x27;void wavfile_testload(const char*)&#x27;:
../../../../../src/lib/formats/wavfile.cpp:278:22: warning: ignoring return value of &#x27;size_t fread(void*, size_t, size_t, FILE*)&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  278 |                 fread(&amp;wavsamp, 1, 2, f);
      |                 ~~~~~^~~~~~~~~~~~~~~~~~~
Compiling src/lib/formats/x07_cas.cpp...
Compiling src/lib/formats/x1_tap.cpp...
Compiling src/lib/formats/xdf_dsk.cpp...
Compiling src/lib/formats/zx81_p.cpp...
Archiving libformats.a...
make: *** [makefile:1240: linux_x64] Error 2</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- mame
- mame-tools (mame-tools.tools, mame.tools)
- tochd
- tochd.dist

---

Error logs: `aarch64-linux`

mame
<pre>Compiling src/lib/formats/vdk_dsk.cpp...
Compiling src/lib/formats/vector06_dsk.cpp...
Compiling src/lib/formats/vg5k_cas.cpp...
Compiling src/lib/formats/vgi_dsk.cpp...
Compiling src/lib/formats/victor9k_dsk.cpp...
Compiling src/lib/formats/vt_cas.cpp...
Compiling src/lib/formats/vt_dsk.cpp...
Compiling src/lib/formats/wavfile.cpp...
Compiling src/lib/formats/wd177x_dsk.cpp...
Compiling src/lib/formats/wren_dsk.cpp...
../../../../../src/lib/formats/wavfile.cpp: In function &#x27;void wavfile_testload(const char*)&#x27;:
../../../../../src/lib/formats/wavfile.cpp:278:22: warning: ignoring return value of &#x27;size_t fread(void*, size_t, size_t, FILE*)&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  278 |                 fread(&amp;wavsamp, 1, 2, f);
      |                 ~~~~~^~~~~~~~~~~~~~~~~~~
Compiling src/lib/formats/x07_cas.cpp...
Compiling src/lib/formats/x1_tap.cpp...
Compiling src/lib/formats/xdf_dsk.cpp...
Compiling src/lib/formats/zx81_p.cpp...
Archiving libformats.a...
make: *** [makefile:1250: linux] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- mame
- mame-tools (mame-tools.tools, mame.tools)
- tochd
- tochd.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- mame
- mame-tools (mame-tools.tools, mame.tools)
- tochd
- tochd.dist
