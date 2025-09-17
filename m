From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Wed, 17 Sep 2025 10:25:23 +0000
Message-ID: <443695.c3302342970@nixpkgs.nixlore.dev>
In-Reply-To: <443695@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#issuecomment-3302342970
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443695`
Commit: [`1ae882f49c70edd258b3af725d6247d592a106e4`](https://github.com/NixOS/nixpkgs/commit/1ae882f49c70edd258b3af725d6247d592a106e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ae882f49c70edd258b3af725d6247d592a106e4..pull/443695/head))
Merge: [`320a7307a8f423b608967521ea3464ccb18b5f6a`](https://github.com/NixOS/nixpkgs/commit/320a7307a8f423b608967521ea3464ccb18b5f6a)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17794139529

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- backrest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- backrest

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- backrest

---

Error logs: `x86_64-darwin`

backrest
<pre>Building subPackage ./internal/orchestrator/logging
Building subPackage ./internal/orchestrator/repo
Building subPackage ./internal/orchestrator/tasks
Building subPackage ./internal/protoutil
Building subPackage ./internal/queue
Building subPackage ./internal/resticinstaller
Building subPackage ./internal/testutil
Building subPackage ./pkg/restic
Building subPackage ./test/helpers
Building subPackage ./webui
buildPhase completed in 3 minutes 51 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.9.2.drv-9079-3653977858/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/garethgeorge/backrest/internal/api	1.324s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- backrest

---

Error logs: `aarch64-darwin`

backrest
<pre>Building subPackage ./internal/orchestrator/logging
Building subPackage ./internal/orchestrator/repo
Building subPackage ./internal/orchestrator/tasks
Building subPackage ./internal/protoutil
Building subPackage ./internal/queue
Building subPackage ./internal/resticinstaller
Building subPackage ./internal/testutil
Building subPackage ./pkg/restic
Building subPackage ./test/helpers
Building subPackage ./webui
buildPhase completed in 53 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.9.2.drv-13865-3702401323/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/garethgeorge/backrest/internal/api	0.025s
FAIL</pre>
