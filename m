From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scion-apps: disable url-parse tests on go 1.26, fix sandboxed Darwin build
Date: Sat, 23 May 2026 09:05:51 +0000
Message-ID: <523278.c4524905849@nixpkgs.nixlore.dev>
In-Reply-To: <523278@nixpkgs.nixlore.dev>
References: <523278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523278#issuecomment-4524905849
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523278`
Commit: [`0584843042a1b0e6489b94bab0543f0349b18fc3`](https://github.com/NixOS/nixpkgs/commit/0584843042a1b0e6489b94bab0543f0349b18fc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0584843042a1b0e6489b94bab0543f0349b18fc3..pull/523278/head))
Merge: [`d5cfbb231e036ea5b22cb6cdd8fb0a62eb57ae69`](https://github.com/NixOS/nixpkgs/commit/d5cfbb231e036ea5b22cb6cdd8fb0a62eb57ae69)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26328345088

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scion-apps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scion-apps

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- scion-apps

---

Error logs: `x86_64-darwin`

scion-apps
<pre>Building subPackage ./ssh/server/ssh
Building subPackage ./ssh/utils
Building subPackage ./web-gateway
Building subPackage ./webapp
Building subPackage ./webapp/lib
Building subPackage ./webapp/models
Building subPackage ./webapp/models/path
Building subPackage ./webapp/util
buildPhase completed in 4 minutes 26 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/netsec-ethz/scion-apps/bat/httplib	[no test files]
?   	github.com/netsec-ethz/scion-apps/bwtester/bwtest	[no test files]
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-3892-1110305260/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x725
FAIL	github.com/netsec-ethz/scion-apps/bwtester/bwtestclient	0.981s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- scion-apps

---

Error logs: `aarch64-darwin`

scion-apps
<pre>Building subPackage ./ssh/server/ssh
Building subPackage ./ssh/utils
Building subPackage ./web-gateway
Building subPackage ./webapp
Building subPackage ./webapp/lib
Building subPackage ./webapp/models
Building subPackage ./webapp/models/path
Building subPackage ./webapp/util
buildPhase completed in 1 minutes 44 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
?   	github.com/netsec-ethz/scion-apps/bat/httplib	[no test files]
?   	github.com/netsec-ethz/scion-apps/bwtester/bwtest	[no test files]
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-20836-2277349418/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5ac
FAIL	github.com/netsec-ethz/scion-apps/bwtester/bwtestclient	0.032s
FAIL</pre>
