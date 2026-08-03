From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semcode: init at 0.1.1
Date: Mon, 03 Aug 2026 21:26:31 +0000
Message-ID: <543230.c5171915098@nixpkgs.nixlore.dev>
In-Reply-To: <543230@nixpkgs.nixlore.dev>
References: <543230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543230#issuecomment-5171915098
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543230`
Commit: `690ba546c22145f2d7df198298ecbd210e9b02a5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- semcode

---
### `aarch64-linux`

  :x: 1 package failed to build:

- semcode

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- semcode

---

semcode
<pre>   Compiling stfu8 v0.2.7
   Compiling murmurhash32 v0.3.1
   Compiling linux-raw-sys v0.4.15
   Compiling radium v0.7.0
   Compiling brotli-decompressor v5.0.0
   Compiling xxhash-rust v0.8.15
   Compiling tap v1.0.1
   Compiling jobserver v0.1.34
   Compiling downcast-rs v2.0.2
   Compiling utf8parse v0.2.2
   Compiling fst v0.4.7
   Compiling nom v7.1.3
   Compiling fastdivide v0.4.2
   Compiling bitpacking v0.9.3
For more information about this error, try `rustc --explain E0512`.
   Compiling wyz v0.5.1
   Compiling lru v0.12.5
   Compiling webpki-roots v1.0.6
error: could not compile `ethnum` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

semcode
<pre>   Compiling sync_wrapper v1.0.2
   Compiling nom v8.0.0
   Compiling ethnum v1.5.2
   Compiling fast-float2 v0.2.3
error[E0512]: cannot transmute between types of different sizes, or dependently-sized types
  --&gt; /build/semcode-0.1.1-vendor/source-registry-0/ethnum-1.5.2/src/error.rs:16:14
   |
16 |     unsafe { mem::transmute(()) }
   |              ^^^^^^^^^^^^^^
   |
   = note: source type: `()` (0 bits)
   = note: target type: `TryFromIntError` (8 bits)

   Compiling httpdate v1.0.3
   Compiling pin-utils v0.1.0
   Compiling unicode-bom v2.0.3
   Compiling glob v0.3.3
For more information about this error, try `rustc --explain E0512`.
error: could not compile `ethnum` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

semcode
<pre>   Compiling pin-project-internal v1.1.11
   Compiling nom v8.0.0
   Compiling glob v0.3.3
   Compiling pin-utils v0.1.0
   Compiling unicode-bom v2.0.3
   Compiling fast-float2 v0.2.3
   Compiling httpdate v1.0.3
   Compiling ethnum v1.5.2
error[E0512]: cannot transmute between types of different sizes, or dependently-sized types
  --&gt; /nix/var/nix/builds/nix-86078-2277581732/semcode-0.1.1-vendor/source-registry-0/ethnum-1.5.2/src/error.rs:16:14
   |
16 |     unsafe { mem::transmute(()) }
   |              ^^^^^^^^^^^^^^
   |
   = note: source type: `()` (0 bits)
   = note: target type: `TryFromIntError` (8 bits)

For more information about this error, try `rustc --explain E0512`.
error: could not compile `ethnum` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
