From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Wed, 23 Jul 2025 12:39:22 +0000
Message-ID: <427717.c3107896096@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3107896096
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427717`
Commit: [`8175505ab4a80630a622175e63955c7b71b3e964`](https://github.com/NixOS/nixpkgs/commit/8175505ab4a80630a622175e63955c7b71b3e964) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8175505ab4a80630a622175e63955c7b71b3e964..pull/427717/head))
Merge: [`300f024ada5f1f2a8cf236f64ee5d5c7ad741f6d`](https://github.com/NixOS/nixpkgs/commit/300f024ada5f1f2a8cf236f64ee5d5c7ad741f6d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16470617291

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2rkwxnr9v61xp8c0bmmxzgs37q1rqj40-go-httpbin-2.18.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427717-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7dk9pdjr1f5ibd2cdc3am0mlj4lchckp-go-httpbin-2.18.3
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- go-httpbin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-httpbin

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- go-httpbin

---

Error logs: `aarch64-darwin`

go-httpbin
<pre>Building subPackage ./cmd/go-httpbin
Building subPackage ./httpbin
Building subPackage ./httpbin/cmd
Building subPackage ./httpbin/digest
Building subPackage ./httpbin/websocket
Building subPackage ./internal/testing/assert
Building subPackage ./internal/testing/must
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
ok  	github.com/mccutchen/go-httpbin/v2/httpbin	5.302s
ok  	github.com/mccutchen/go-httpbin/v2/httpbin/cmd	0.011s
ok  	github.com/mccutchen/go-httpbin/v2/httpbin/digest	0.007s
--- FAIL: TestConnectionLimits (0.00s)
    --- FAIL: TestConnectionLimits/client_closing_connection (0.11s)
        websocket_test.go:337: raw request:
            &quot;GET /websocket/echo HTTP/1.1\r\nHost: test\r\nConnection: upgrade\r\nUpgrade: websocket\r\nSec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==\r\nSec-WebSocket-Version: 13\r\n\r\n&quot;
        websocket_test.go:366: expected value between 90ms and 110ms, got 111.987709ms
FAIL
FAIL	github.com/mccutchen/go-httpbin/v2/httpbin/websocket	0.521s
FAIL</pre>
