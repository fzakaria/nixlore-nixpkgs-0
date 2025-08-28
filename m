From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-plus: 1.2.6 -> 1.2.6-unstable-2025-08-13
Date: Thu, 28 Aug 2025 10:31:04 +0000
Message-ID: <437862.c3232928123@nixpkgs.nixlore.dev>
In-Reply-To: <437862@nixpkgs.nixlore.dev>
References: <437862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437862#issuecomment-3232928123
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437862`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17292939759

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- warp-plus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- warp-plus

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- warp-plus

---

Error logs: `x86_64-darwin`

warp-plus
<pre>Building subPackage ./wireguard/device
Building subPackage ./wireguard/ipc
Building subPackage ./wireguard/ipc/namedpipe
package github.com/bepass-org/warp-plus/wireguard/ipc/namedpipe: build constraints exclude all Go files in /nix/build/nix-build-warp-plus-1.2.6-unstable-2025-08-13.drv-3704-3223261407/source/wireguard/ipc/namedpipe
Building subPackage ./wireguard/ratelimiter
Building subPackage ./wireguard/replay
Building subPackage ./wireguard/rwcancel
Building subPackage ./wireguard/tai64n
Building subPackage ./wireguard/tun
Building subPackage ./wireguard/tun/netstack
Building subPackage ./wireguard/tun/tuntest
Building subPackage ./wiresocks
buildPhase completed in 3 minutes 55 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestStdNetBindReceiveFuncAfterClose (0.01s)
    bind_std_test.go:15: listen udp4 :0: bind: operation not permitted
FAIL
FAIL	github.com/bepass-org/warp-plus/wireguard/conn	0.439s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- warp-plus

---

Error logs: `aarch64-darwin`

warp-plus
<pre>Building subPackage ./wireguard/device
Building subPackage ./wireguard/ipc
Building subPackage ./wireguard/ipc/namedpipe
package github.com/bepass-org/warp-plus/wireguard/ipc/namedpipe: build constraints exclude all Go files in /nix/build/nix-build-warp-plus-1.2.6-unstable-2025-08-13.drv-3163-2633451539/source/wireguard/ipc/namedpipe
Building subPackage ./wireguard/ratelimiter
Building subPackage ./wireguard/replay
Building subPackage ./wireguard/rwcancel
Building subPackage ./wireguard/tai64n
Building subPackage ./wireguard/tun
Building subPackage ./wireguard/tun/netstack
Building subPackage ./wireguard/tun/tuntest
Building subPackage ./wiresocks
buildPhase completed in 57 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
--- FAIL: TestStdNetBindReceiveFuncAfterClose (0.00s)
    bind_std_test.go:15: listen udp4 :0: bind: operation not permitted
FAIL
FAIL	github.com/bepass-org/warp-plus/wireguard/conn	0.007s
FAIL</pre>
