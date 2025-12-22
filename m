From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubedock: 0.19.0 -> 0.20.0
Date: Mon, 22 Dec 2025 20:40:12 +0000
Message-ID: <473360.c3684091976@nixpkgs.nixlore.dev>
In-Reply-To: <473360@nixpkgs.nixlore.dev>
References: <473360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473360#issuecomment-3684091976
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473360`
Commit: [`8851ae95e093a3de3f06fe6ac13e2efbbb9a4696`](https://github.com/NixOS/nixpkgs/commit/8851ae95e093a3de3f06fe6ac13e2efbbb9a4696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8851ae95e093a3de3f06fe6ac13e2efbbb9a4696..pull/473360/head))
Merge: [`64967be09016a4f7278c6f5bdb720eb3a3ab4f82`](https://github.com/NixOS/nixpkgs/commit/64967be09016a4f7278c6f5bdb720eb3a3ab4f82)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20443031314

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473360-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3b4wkix22dpfips03ppk5ipy3b7k5h2c-kubedock-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473360-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/778w2qikyz67pyp355837gcvfyr8a4j1-kubedock-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubedock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubedock

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kubedock

---

Error logs: `x86_64-darwin`

kubedock
<pre>    util_test.go:103: failed test 0/85 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/86 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/87 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/88 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/89 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/90 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/91 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/92 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/93 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/94 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/95 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/96 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/97 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/98 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/99 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
--- FAIL: TestMapContainerTCPPortsSkipBoundPorts (0.00s)
    util_test.go:133: unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
FAIL
FAIL	github.com/joyrex2001/kubedock/internal/backend	5.448s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kubedock

---

Error logs: `aarch64-darwin`

kubedock
<pre>    util_test.go:103: failed test 0/85 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/86 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/87 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/88 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/89 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/90 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/91 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/92 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/93 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/94 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/95 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/96 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/97 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/98 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
    util_test.go:103: failed test 0/99 - unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
--- FAIL: TestMapContainerTCPPortsSkipBoundPorts (0.00s)
    util_test.go:133: unexpected error: listen tcp 0.0.0.0:0: bind: operation not permitted
FAIL
FAIL	github.com/joyrex2001/kubedock/internal/backend	4.109s
FAIL</pre>
