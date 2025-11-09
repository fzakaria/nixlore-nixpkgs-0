From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal: Add versionCheckHook
Date: Sun, 09 Nov 2025 00:44:47 +0000
Message-ID: <459270.c3507248081@nixpkgs.nixlore.dev>
In-Reply-To: <459270@nixpkgs.nixlore.dev>
References: <459270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459270#issuecomment-3507248081
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459270`
Commit: [`9e4dfb8b2ca68b11a59b3adad384f7b8c1102601`](https://github.com/NixOS/nixpkgs/commit/9e4dfb8b2ca68b11a59b3adad384f7b8c1102601) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e4dfb8b2ca68b11a59b3adad384f7b8c1102601..pull/459270/head))
Merge: [`14ff869b9494aa1c0b4312f0ac608e17534187cc`](https://github.com/NixOS/nixpkgs/commit/14ff869b9494aa1c0b4312f0ac608e17534187cc)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/19200681196

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- temporal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- temporal

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- temporal

---

Error logs: `x86_64-darwin`

temporal
<pre>Building subPackage ./tools/tdbg/tdbgtest
Building subPackage ./tools/testrunner
Building subPackage ./tools/tests
buildPhase completed in 12 minutes 27 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6337-1365940603/ in /nix/store/w186744lrma5710ak0cmjlvfq7h3v95p-temporal-1.29.1...
patching script interpreter paths in /nix/store/w186744lrma5710ak0cmjlvfq7h3v95p-temporal-1.29.1
stripping (with command strip and flags -S) in  /nix/store/w186744lrma5710ak0cmjlvfq7h3v95p-temporal-1.29.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 1.29.1 in the output of the command /nix/store/w186744lrma5710ak0cmjlvfq7h3v95p-temporal-1.29.1/bin/temporal-server --version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x713</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- temporal

---

Error logs: `aarch64-darwin`

temporal
<pre>Building subPackage ./tools/tdbg/tdbgtest
Building subPackage ./tools/testrunner
Building subPackage ./tools/tests
buildPhase completed in 3 minutes 52 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-11374-1200859740/ in /nix/store/xl1zyx7nvjxmvs606ygqsqhh303970qc-temporal-1.29.1...
patching script interpreter paths in /nix/store/xl1zyx7nvjxmvs606ygqsqhh303970qc-temporal-1.29.1
stripping (with command strip and flags -S) in  /nix/store/xl1zyx7nvjxmvs606ygqsqhh303970qc-temporal-1.29.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 1.29.1 in the output of the command /nix/store/xl1zyx7nvjxmvs606ygqsqhh303970qc-temporal-1.29.1/bin/temporal-server --version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
