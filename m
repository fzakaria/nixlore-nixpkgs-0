From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.24.0 -> 0.24.1
Date: Thu, 21 Aug 2025 07:22:53 +0000
Message-ID: <431844.c3209330583@nixpkgs.nixlore.dev>
In-Reply-To: <431844@nixpkgs.nixlore.dev>
References: <431844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431844#issuecomment-3209330583
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431844`
Commit: `d14900755d04d6c314c2e1d8e9115f1d09daceda`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun

---

Error logs: `x86_64-linux`

rerun
<pre>/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x2a46633) [0x7ffff5740633]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x921407) [0x7ffff361b407]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x9a6c8e) [0x7ffff36a0c8e]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x918bc3) [0x7ffff3612bc3]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x8fb146) [0x7ffff35f5146]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x91fb4a) [0x7ffff3619b4a]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x94c6e0) [0x7ffff36466e0]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x94f313) [0x7ffff3649313]
/nix/store/xhjgrhhjbf0kilrvy8g6dffsw1qz9qfk-rustc-1.88.0/lib/rustlib/x86_64-unknown-linux-gnu/lib/librustc_driver-ed7b9ea6bc16d0f2.so(+0x3f876fb) [0x7ffff6c816fb]
/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x9af08) [0x7ffff2b8bf08]
/nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x1230ac) [0x7ffff2c140ac]

note: we would appreciate a report at https://github.com/rust-lang/rust
help: you can increase rustc's stack size by setting RUST_MIN_STACK=16777216
note: backtrace dumped due to SIGSEGV! resuming signal
error: could not compile `byteorder` (lib)

Caused by:
  process didn't exit successfully: `rustc --crate-name byteorder --edition=2021 /build/rerun-0.24.1-vendor/byteorder-1.5.0/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=z -C panic=abort -C codegen-units=1 --cfg 'feature="default"' --cfg 'feature="std"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "i128", "std"))' -C metadata=d1d4d7a16f696648 -C extra-filename=-31d7419ffe365305 --out-dir /build/source/target_wasm/wasm32-unknown-unknown/web-release/deps --target wasm32-unknown-unknown -C strip=debuginfo -L dependency=/build/source/target_wasm/wasm32-unknown-unknown/web-release/deps -L dependency=/build/source/target_wasm/web-release/deps --cap-lints allow --cfg=web_sys_unstable_apis '--cfg=getrandom_backend="wasm_js"' --cfg=web_sys_unstable_apis '--cfg=getrandom_backend="wasm_js"'` (signal: 11, SIGSEGV: invalid memory reference)
Error: Failed to build Wasm</pre>
