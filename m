From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomo: init at 1.2.1
Date: Thu, 02 Apr 2026 07:14:05 +0000
Message-ID: <504796.c4175182505@nixpkgs.nixlore.dev>
In-Reply-To: <504796@nixpkgs.nixlore.dev>
References: <504796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504796#issuecomment-4175182505
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504796`
Commit: [`b2160ba73af9a55939b50d8348eae70de4cdbe59`](https://github.com/NixOS/nixpkgs/commit/b2160ba73af9a55939b50d8348eae70de4cdbe59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2160ba73af9a55939b50d8348eae70de4cdbe59..pull/504796/head))
Merge: [`74dd6a713c0ecc097bc27928158cfed05fc4dae1`](https://github.com/NixOS/nixpkgs/commit/74dd6a713c0ecc097bc27928158cfed05fc4dae1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23888542826

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pomo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pomo

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pomo

---

Error logs: `x86_64-darwin`

pomo
<pre>Building subPackage ./cmd
Building subPackage ./config
Building subPackage ./db
Building subPackage ./ui
Building subPackage ./ui/ascii
Building subPackage ./ui/colors
Building subPackage ./ui/confirm
Building subPackage ./ui/stats
Building subPackage ./ui/stats/components
Building subPackage ./ui/summary
buildPhase completed in 1 minutes 40 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-4995-2342031749/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x705
FAIL	github.com/Bahaaio/pomo/cmd	0.655s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pomo

---

Error logs: `aarch64-darwin`

pomo
<pre>Building subPackage ./cmd
Building subPackage ./config
Building subPackage ./db
Building subPackage ./ui
Building subPackage ./ui/ascii
Building subPackage ./ui/colors
Building subPackage ./ui/confirm
Building subPackage ./ui/stats
Building subPackage ./ui/stats/components
Building subPackage ./ui/summary
buildPhase completed in 48 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-11952-2557716170/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x594
FAIL	github.com/Bahaaio/pomo/cmd	0.035s
FAIL</pre>
