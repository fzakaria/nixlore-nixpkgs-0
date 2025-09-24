From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Wed, 24 Sep 2025 16:17:29 +0000
Message-ID: <445812.c3329740969@nixpkgs.nixlore.dev>
In-Reply-To: <445812@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#issuecomment-3329740969
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445812`
Commit: `d7306ebd7ccd054d4018d1c3f39e832e68afbada`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :x: 24 packages failed to build:

- libsignal-ffi
- open-webui
- open-webui.dist
- python312Packages.ddgs
- python312Packages.ddgs.dist
- python312Packages.duckduckgo-search
- python312Packages.duckduckgo-search.dist
- python312Packages.primp
- python312Packages.primp.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.duckduckgo-search
- python313Packages.duckduckgo-search.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- signal-desktop

  :white_check_mark: 8 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- ustreamer

---

Error logs: `x86_64-linux`

libsignal-ffi
<pre>    |
   ::: /build/source/target/x86_64-unknown-linux-gnu/release/build/boring-sys-2773a803d833ebfc/out/bindings.rs:3:253192
    |
3   | ...512 : i32 = 2054 ; pub const SSL_CURVE_SECP256R1 : i32 = 23 ; pub const SSL_CURVE_SECP384R1 : i32 = 24 ; pub const SSL_CURVE_SECP521R1...
    |                       ----------------------------------- similarly named constant `SSL_CURVE_SECP256R1` defined here

   Compiling poksho v0.7.0 (/build/source/rust/poksho)
   Compiling ed25519-dalek v2.1.1
   Compiling libsignal-core v0.1.0 (/build/source/rust/core)
   Compiling libcrux-traits v0.0.2
   Compiling tungstenite v0.27.0
   Compiling libcrux-sha2 v0.0.2
   Compiling zkcredential v0.1.0 (/build/source/rust/zkcredential)
   Compiling signal-media v0.1.0 (/build/source/rust/media)
   Compiling signal-crypto v0.1.0 (/build/source/rust/crypto)
   Compiling tokio-tungstenite v0.27.0
Some errors have detailed explanations: E0425, E0531.
For more information about an error, try `rustc --explain E0425`.
error: could not compile `boring` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
