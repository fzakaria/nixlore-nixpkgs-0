From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmtiles: 1.28.1 -> 1.28.2
Date: Mon, 20 Oct 2025 16:26:03 +0000
Message-ID: <453866.c3422820586@nixpkgs.nixlore.dev>
In-Reply-To: <453866@nixpkgs.nixlore.dev>
References: <453866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453866#issuecomment-3422820586
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453866`
Commit: [`7e0958e5b51d0160d41fd9f659b3f7369be26c46`](https://github.com/NixOS/nixpkgs/commit/7e0958e5b51d0160d41fd9f659b3f7369be26c46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e0958e5b51d0160d41fd9f659b3f7369be26c46..pull/453866/head))
Merge: [`bd1a638c26ac0b2aad1479a729af56d0f80c1c06`](https://github.com/NixOS/nixpkgs/commit/bd1a638c26ac0b2aad1479a729af56d0f80c1c06)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18658001313

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pmtiles

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pmtiles

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pmtiles

---

Error logs: `x86_64-darwin`

pmtiles
<pre>source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Building subPackage ./caddy
Building subPackage ./pmtiles
buildPhase completed in 5 minutes 21 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-24868-2748848474/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x713
FAIL	github.com/protomaps/go-pmtiles/pmtiles	1.377s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pmtiles

---

Error logs: `aarch64-darwin`

pmtiles
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Building subPackage ./caddy
Building subPackage ./pmtiles
buildPhase completed in 1 minutes 34 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-7056-3991393632/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x5b8
FAIL	github.com/protomaps/go-pmtiles/pmtiles	0.051s
FAIL</pre>
