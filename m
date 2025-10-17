From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litestream: 0.3.13 -> 0.5.2
Date: Fri, 17 Oct 2025 19:08:34 +0000
Message-ID: <452750.c3416764569@nixpkgs.nixlore.dev>
In-Reply-To: <452750@nixpkgs.nixlore.dev>
References: <452750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452750#issuecomment-3416764569
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452750`
Commit: [`faeab7c3684d494575804a6e03adbbdb9619e1e2`](https://github.com/NixOS/nixpkgs/commit/faeab7c3684d494575804a6e03adbbdb9619e1e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/faeab7c3684d494575804a6e03adbbdb9619e1e2..pull/452750/head))
Merge: [`b190ec9700db61d61a0371746668ce4c2085eb31`](https://github.com/NixOS/nixpkgs/commit/b190ec9700db61d61a0371746668ce4c2085eb31)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18600619148

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- litestream
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- litestream
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- litestream

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

litestream
<pre>Building subPackage ./cmd/litestream-vfs
package github.com/benbjohnson/litestream/cmd/litestream-vfs: build constraints exclude all Go files in /nix/build/nix-5488-2754197269/source/cmd/litestream-vfs
Building subPackage ./file
Building subPackage ./gs
Building subPackage ./internal
Building subPackage ./internal/testingutil
Building subPackage ./mock
Building subPackage ./nats
Building subPackage ./s3
Building subPackage ./sftp
buildPhase completed in 4 minutes 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-5488-2754197269/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/benbjohnson/litestream	1.461s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- litestream

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

litestream
<pre>Building subPackage ./cmd/litestream-vfs
package github.com/benbjohnson/litestream/cmd/litestream-vfs: build constraints exclude all Go files in /nix/build/nix-8808-3923099313/source/cmd/litestream-vfs
Building subPackage ./file
Building subPackage ./gs
Building subPackage ./internal
Building subPackage ./internal/testingutil
Building subPackage ./mock
Building subPackage ./nats
Building subPackage ./s3
Building subPackage ./sftp
buildPhase completed in 1 minutes 29 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-8808-3923099313/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/benbjohnson/litestream	0.064s
FAIL</pre>
