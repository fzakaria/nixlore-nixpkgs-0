From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Thu, 18 Sep 2025 11:48:39 +0000
Message-ID: <443695.c3307026422@nixpkgs.nixlore.dev>
In-Reply-To: <443695@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#issuecomment-3307026422
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443695`
Commit: [`c34d11fbc990acc7d32b2162262328cf8528e03a`](https://github.com/NixOS/nixpkgs/commit/c34d11fbc990acc7d32b2162262328cf8528e03a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c34d11fbc990acc7d32b2162262328cf8528e03a..pull/443695/head))
Merge: [`4c731020c74dcdd1942297b2f6d3d115d1de8276`](https://github.com/NixOS/nixpkgs/commit/4c731020c74dcdd1942297b2f6d3d115d1de8276)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/17827334701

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
buildPhase completed in 3 minutes 23 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.9.2.drv-6928-1740158750/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/garethgeorge/backrest/internal/api	1.351s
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
buildPhase completed in 35 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-backrest-1.9.2.drv-7983-658002823/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/garethgeorge/backrest/internal/api	0.033s
FAIL</pre>
