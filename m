From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] pocket-id: fix CVE-2026-43983, 1.15.0 -> 1.16.0
Date: Wed, 13 May 2026 18:10:52 +0000
Message-ID: <519749.c4443975125@nixpkgs.nixlore.dev>
In-Reply-To: <519749@nixpkgs.nixlore.dev>
References: <519749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519749#issuecomment-4443975125
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519749`
Commit: [`02bd18ef8069c19768d100e71f39bf425208ea59`](https://github.com/NixOS/nixpkgs/commit/02bd18ef8069c19768d100e71f39bf425208ea59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02bd18ef8069c19768d100e71f39bf425208ea59..pull/519749/head))
Merge: [`ba8588cb2bba17b4163bbc473fbebde1c4c87faa`](https://github.com/NixOS/nixpkgs/commit/ba8588cb2bba17b4163bbc473fbebde1c4c87faa)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/25816466983

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocket-id

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `x86_64-darwin`

pocket-id
<pre>Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/sqlite
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 7 minutes 14 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-5557-1987663467/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	2.382s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pocket-id

---

Error logs: `aarch64-darwin`

pocket-id
<pre>Building subPackage ./internal/utils/cookie
Building subPackage ./internal/utils/crypto
Building subPackage ./internal/utils/email
Building subPackage ./internal/utils/image
Building subPackage ./internal/utils/jwk
Building subPackage ./internal/utils/signals
Building subPackage ./internal/utils/sqlite
Building subPackage ./internal/utils/systemd
Building subPackage ./internal/utils/testing
Building subPackage ./resources
buildPhase completed in 2 minutes 2 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-5427-2389105537/source/backend/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/pocket-id/pocket-id/backend/internal/bootstrap	0.045s
FAIL</pre>
