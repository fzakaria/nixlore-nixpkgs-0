From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scip: 0.5.1 -> 0.6.1
Date: Wed, 05 Nov 2025 10:17:45 +0000
Message-ID: <458426.c3490354889@nixpkgs.nixlore.dev>
In-Reply-To: <458426@nixpkgs.nixlore.dev>
References: <458426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458426#issuecomment-3490354889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458426`
Commit: `ca470c774e3e427d0f6b6ae77e737735073224fe`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scip

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- scip

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- scip

---

Error logs: `x86_64-darwin`

scip
<pre>Building subPackage ./bindings/go/scip/memtest
github.com/sourcegraph/scip/bindings/go/scip/memtest: no non-test Go files in /nix/var/nix/builds/nix-64784-642312588/source/bindings/go/scip/memtest
Building subPackage ./bindings/go/scip/speedtest
Building subPackage ./bindings/go/scip/testutil
Building subPackage ./cmd/scip
Building subPackage ./cmd/scip/tests/reprolang/bindings/go/repro
Building subPackage ./cmd/scip/tests/reprolang/src
buildPhase completed in 3 minutes 57 seconds
Running phase: checkPhase
ok      github.com/sourcegraph/scip/bindings/go/scip    1.433s
ok      github.com/sourcegraph/scip/bindings/go/scip/internal   0.888s [no tests to run]
ok      github.com/sourcegraph/scip/bindings/go/scip/memtest    4.922s
ok      github.com/sourcegraph/scip/bindings/go/scip/testutil   0.756s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /nix/var/nix/builds/nix-64784-642312588/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL    github.com/sourcegraph/scip/cmd/scip    1.615s
FAIL</pre>

---

Error logs: `aarch64-darwin`

scip
<pre>Building subPackage ./bindings/go/scip/memtest
github.com/sourcegraph/scip/bindings/go/scip/memtest: no non-test Go files in /nix/var/nix/builds/nix-63660-12907065/source/bindings/go/scip/memtest
Building subPackage ./bindings/go/scip/speedtest
Building subPackage ./bindings/go/scip/testutil
Building subPackage ./cmd/scip
Building subPackage ./cmd/scip/tests/reprolang/bindings/go/repro
Building subPackage ./cmd/scip/tests/reprolang/src
buildPhase completed in 1 minutes 16 seconds
Running phase: checkPhase
ok      github.com/sourcegraph/scip/bindings/go/scip    0.500s
ok      github.com/sourcegraph/scip/bindings/go/scip/internal   0.922s [no tests to run]
ok      github.com/sourcegraph/scip/bindings/go/scip/memtest    1.057s
ok      github.com/sourcegraph/scip/bindings/go/scip/testutil   0.265s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /nix/var/nix/builds/nix-63660-12907065/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL    github.com/sourcegraph/scip/cmd/scip    0.390s
FAIL</pre>
