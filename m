From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.12.0-unstable-2025-10-13
Date: Mon, 27 Oct 2025 20:37:57 +0000
Message-ID: <456277.c3453213112@nixpkgs.nixlore.dev>
In-Reply-To: <456277@nixpkgs.nixlore.dev>
References: <456277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456277#issuecomment-3453213112
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456277`
Commit: [`a9da77eccbcaa9bd116d93118935199f5d0faf45`](https://github.com/NixOS/nixpkgs/commit/a9da77eccbcaa9bd116d93118935199f5d0faf45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9da77eccbcaa9bd116d93118935199f5d0faf45..pull/456277/head))
Merge: [`e7da4a2cb4c85005d25f80fccd6f51939d40dd92`](https://github.com/NixOS/nixpkgs/commit/e7da4a2cb4c85005d25f80fccd6f51939d40dd92)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18853881547

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scion

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scion

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- scion

---

Error logs: `x86_64-darwin`

scion
<pre>Building subPackage ./scion-pki/conf
Building subPackage ./scion-pki/encoding
Building subPackage ./scion-pki/file
Building subPackage ./scion-pki/key
Building subPackage ./scion-pki/testcrypto
Building subPackage ./scion-pki/trcs
Building subPackage ./scion/cmd/scion
Building subPackage ./scion/ping
Building subPackage ./scion/showpaths
Building subPackage ./scion/traceroute
buildPhase completed in 11 minutes 6 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-8484-3924952198/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/scionproto/scion/control	1.719s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- scion

---

Error logs: `aarch64-darwin`

scion
<pre>Building subPackage ./scion-pki/conf
Building subPackage ./scion-pki/encoding
Building subPackage ./scion-pki/file
Building subPackage ./scion-pki/key
Building subPackage ./scion-pki/testcrypto
Building subPackage ./scion-pki/trcs
Building subPackage ./scion/cmd/scion
Building subPackage ./scion/ping
Building subPackage ./scion/showpaths
Building subPackage ./scion/traceroute
buildPhase completed in 3 minutes 13 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-6773-4069164822/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/scionproto/scion/control	0.042s
FAIL</pre>
