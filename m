From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windowtolayer: 0-unstable-2025-01-26 -> 0.3.1
Date: Wed, 08 Oct 2025 04:59:56 +0000
Message-ID: <449649.c3379572463@nixpkgs.nixlore.dev>
In-Reply-To: <449649@nixpkgs.nixlore.dev>
References: <449649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449649#issuecomment-3379572463
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449649`
Commit: [`f8804c71096036fb2ce1a40c466598825c35a1e2`](https://github.com/NixOS/nixpkgs/commit/f8804c71096036fb2ce1a40c466598825c35a1e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8804c71096036fb2ce1a40c466598825c35a1e2..pull/449649/head))
Merge: [`8fb77b526526610990982ec7bb88702c258c7592`](https://github.com/NixOS/nixpkgs/commit/8fb77b526526610990982ec7bb88702c258c7592)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18334137649

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449649-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/98g7avqp5a6l7p7zrgq1rk7g00v30581-windowtolayer-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449649-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/52f0xyczjqzk388nyp7dll8bp1rsj9gg-windowtolayer-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- windowtolayer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- windowtolayer

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- windowtolayer

---

Error logs: `x86_64-darwin`

windowtolayer
<pre>   Compiling windowtolayer v0.3.0 (/nix/build/nix-24309-2799741992/source)
   Compiling bitflags v2.4.1
   Compiling log v0.4.22
   Compiling errno v0.3.13
   Compiling lexopt v0.3.0
   Compiling arrayvec v0.7.6
error[E0599]: no associated item named `NONBLOCK` found for struct `SocketFlags` in the current scope
   --&gt; src/main.rs:121:31
    |
121 |             net::SocketFlags::NONBLOCK,
    |                               ^^^^^^^^ associated item not found in `SocketFlags`

error[E0599]: no associated item named `NONBLOCK` found for struct `SocketFlags` in the current scope
   --&gt; src/main.rs:667:27
    |
667 |         net::SocketFlags::NONBLOCK,
    |                           ^^^^^^^^ associated item not found in `SocketFlags`

For more information about this error, try `rustc --explain E0599`.
error: could not compile `windowtolayer` (bin &quot;windowtolayer&quot;) due to 2 previous errors</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- windowtolayer

---

Error logs: `aarch64-darwin`

windowtolayer
<pre>   Compiling bitflags v2.4.1
   Compiling windowtolayer v0.3.0 (/nix/build/nix-14283-3308304081/source)
   Compiling arrayvec v0.7.6
   Compiling log v0.4.22
   Compiling errno v0.3.13
   Compiling lexopt v0.3.0
error[E0599]: no associated item named `NONBLOCK` found for struct `SocketFlags` in the current scope
   --&gt; src/main.rs:121:31
    |
121 |             net::SocketFlags::NONBLOCK,
    |                               ^^^^^^^^ associated item not found in `SocketFlags`

error[E0599]: no associated item named `NONBLOCK` found for struct `SocketFlags` in the current scope
   --&gt; src/main.rs:667:27
    |
667 |         net::SocketFlags::NONBLOCK,
    |                           ^^^^^^^^ associated item not found in `SocketFlags`

For more information about this error, try `rustc --explain E0599`.
error: could not compile `windowtolayer` (bin &quot;windowtolayer&quot;) due to 2 previous errors</pre>
