From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapidraw: 1.4.5 -> 1.4.11
Date: Sat, 24 Jan 2026 10:16:30 +0000
Message-ID: <482780.c3794411940@nixpkgs.nixlore.dev>
In-Reply-To: <482780@nixpkgs.nixlore.dev>
References: <482780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482780#issuecomment-3794411940
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482780`
Commit: [`c7de2cbf831cbb718ee6d507c2309ff08cf65a07`](https://github.com/NixOS/nixpkgs/commit/c7de2cbf831cbb718ee6d507c2309ff08cf65a07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7de2cbf831cbb718ee6d507c2309ff08cf65a07..pull/482780/head))
Merge: [`3758bc0ed3fb2df30c3e7001b0f48669f4766ff2`](https://github.com/NixOS/nixpkgs/commit/3758bc0ed3fb2df30c3e7001b0f48669f4766ff2)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/21312585999

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rapidraw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rapidraw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rapidraw

---

Error logs: `x86_64-darwin`

rapidraw
<pre>   Compiling trash v5.2.5
   Compiling objc2-web-kit v0.3.2
   Compiling tao v0.34.5
   Compiling window-vibrancy v0.6.0
   Compiling muda v0.17.1
   Compiling wry v0.53.5
   Compiling tauri-runtime v2.9.2
   Compiling tauri-runtime-wry v2.9.3
   Compiling rfd v0.15.4
   Compiling window-vibrancy v0.7.1
   Compiling tauri-plugin-single-instance v2.3.6
    Finished `release` profile [optimized] target(s) in 5m 40s
     Running unittests src/main.rs (/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/deps/RapidRAW-2dcd01830ffd97c9)
dyld[72142]: Library not loaded: @rpath/libonnxruntime.1.23.2.dylib
  Referenced from: &lt;02AF2010-EDDF-3701-89C4-3649886C5914&gt; /nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/deps/RapidRAW-2dcd01830ffd97c9
  Reason: tried: &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/build/blake3-1afb617ff51b0ee6/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/build/esaxx-rs-d4ccb8afff7781e8/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/build/libmimalloc-sys-76da6c3cdb53a264/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/build/objc2-exception-helper-80c893f6a0a8f19a/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/build/onig_sys-739b81080fe420b6/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/deps/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/store/pkmwggj6qv5lls8anqgiprhn68hvlxmf-rustc-1.92.0/lib/rustlib/x86_64-apple-darwin/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-21401-1558938432/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/usr/local/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/usr/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `--bin RapidRAW`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-21401-1558938432/source/target/x86_64-apple-darwin/release/deps/RapidRAW-2dcd01830ffd97c9` (signal: 6, SIGABRT: process abort signal)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rapidraw

---

Error logs: `aarch64-darwin`

rapidraw
<pre>   Compiling trash v5.2.5
   Compiling objc2-web-kit v0.3.2
   Compiling tao v0.34.5
   Compiling tauri-runtime v2.9.2
   Compiling wry v0.53.5
   Compiling window-vibrancy v0.6.0
   Compiling muda v0.17.1
   Compiling tauri-runtime-wry v2.9.3
   Compiling rfd v0.15.4
   Compiling window-vibrancy v0.7.1
   Compiling tauri-plugin-single-instance v2.3.6
    Finished `release` profile [optimized] target(s) in 2m 01s
     Running unittests src/main.rs (/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/deps/RapidRAW-9e33411a8a004654)
dyld[44848]: Library not loaded: @rpath/libonnxruntime.1.23.2.dylib
  Referenced from: &lt;4E83C72B-D4DD-3E87-BB82-12F3D1026C8C&gt; /nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/deps/RapidRAW-9e33411a8a004654
  Reason: tried: &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/build/blake3-d67f391a87c12845/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/build/esaxx-rs-68db7f6071fad011/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/build/libmimalloc-sys-29e3fa681f7547ff/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/build/objc2-exception-helper-914b9747e64795d8/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/build/onig_sys-0445d59b014bd23f/out/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/deps/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/store/jvlj4l47p695shp260frz399wv3y41pw-rustc-1.92.0/lib/rustlib/aarch64-apple-darwin/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/nix/build/nix-26366-1390421912/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/usr/local/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file), &#x27;/usr/lib/libonnxruntime.1.23.2.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `--bin RapidRAW`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-26366-1390421912/source/target/aarch64-apple-darwin/release/deps/RapidRAW-9e33411a8a004654` (signal: 6, SIGABRT: process abort signal)</pre>
