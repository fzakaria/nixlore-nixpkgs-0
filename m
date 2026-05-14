From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Thu, 14 May 2026 11:38:46 +0000
Message-ID: <519959.c4450335614@nixpkgs.nixlore.dev>
In-Reply-To: <519959@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#issuecomment-4450335614
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#519959](https://github.com/NixOS/nixpkgs/pull/519959)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519959`
Commit: [`2fcb32b3974dd41779f31278d6ee561e92c502ed`](https://github.com/NixOS/nixpkgs/commit/2fcb32b3974dd41779f31278d6ee561e92c502ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fcb32b3974dd41779f31278d6ee561e92c502ed..pull/519959/head))
Merge: [`66d9a3eb9c7946073c2269340c9d42c60eff1c44`](https://github.com/NixOS/nixpkgs/commit/66d9a3eb9c7946073c2269340c9d42c60eff1c44)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/25856649733

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- icm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- icm

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- icm

---

Error logs: `x86_64-darwin`

icm
<pre>   Compiling unicase v2.9.0
   Compiling tracing-subscriber v0.3.22
   Compiling mime_guess v2.0.5
   Compiling ratatui v0.29.0
   Compiling axum v0.8.8
   Compiling tar v0.4.45
   Compiling clap v4.5.60
   Compiling rust-embed v8.11.0
   Compiling serde_json_lenient v0.2.4
   Compiling rpassword v5.0.1
   Compiling icm-cli v0.10.49 (/nix/build/nix-9639-2113317039/source/crates/icm-cli)
    Finished `release` profile [optimized] target(s) in 7m 25s
     Running unittests src/main.rs (target/x86_64-apple-darwin/release/deps/icm-f635141ff1853787)
dyld[43323]: Library not loaded: @rpath/libonnxruntime.1.24.4.dylib
  Referenced from: &lt;E3F25C8C-33E5-33B5-B954-674063868D95&gt; /nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/deps/icm-f635141ff1853787
  Reason: tried: &#x27;/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/build/libsqlite3-sys-02088b26bc07f932/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/build/onig_sys-12eacdf959d11ff3/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/build/ring-f9c89d872d1afd90/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/build/sqlite-vec-1e66c5a914d529ec/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/deps/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/store/93qg7k12insfi0dkq3949g7b5sgr1sw2-rustc-1.94.1/lib/rustlib/x86_64-apple-darwin/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/homeless-shelter/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/usr/local/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/usr/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `-p icm-cli --bin icm`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-9639-2113317039/source/target/x86_64-apple-darwin/release/deps/icm-f635141ff1853787` (signal: 6, SIGABRT: process abort signal)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- icm

---

Error logs: `aarch64-darwin`

icm
<pre>   Compiling unicase v2.9.0
   Compiling mime_guess v2.0.5
   Compiling tracing-subscriber v0.3.22
   Compiling axum v0.8.8
   Compiling ratatui v0.29.0
   Compiling tar v0.4.45
   Compiling clap v4.5.60
   Compiling rust-embed v8.11.0
   Compiling serde_json_lenient v0.2.4
   Compiling rpassword v5.0.1
   Compiling icm-cli v0.10.49 (/nix/build/nix-5688-1918940971/source/crates/icm-cli)
    Finished `release` profile [optimized] target(s) in 4m 20s
     Running unittests src/main.rs (target/aarch64-apple-darwin/release/deps/icm-b3508221489a0cc7)
dyld[24792]: Library not loaded: @rpath/libonnxruntime.1.24.4.dylib
  Referenced from: &lt;A1B59C6A-B3FF-3C01-888B-0E4FB38AF050&gt; /nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/deps/icm-b3508221489a0cc7
  Reason: tried: &#x27;/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/build/libsqlite3-sys-2db6950ede3f9559/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/build/onig_sys-ad55c515d52c11d9/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/build/ring-a95a168332be64c1/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/build/sqlite-vec-e0b5e421636638ed/out/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/deps/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/homeless-shelter/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/usr/local/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file), &#x27;/usr/lib/libonnxruntime.1.24.4.dylib&#x27; (no such file, not in dyld cache)
error: test failed, to rerun pass `-p icm-cli --bin icm`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-5688-1918940971/source/target/aarch64-apple-darwin/release/deps/icm-b3508221489a0cc7` (signal: 6, SIGABRT: process abort signal)</pre>
