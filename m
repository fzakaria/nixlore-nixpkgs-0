From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] hatchet: 0.6.0 -> 0.8.10
Date: Wed, 14 Jan 2026 19:23:03 +0000
Message-ID: <480120.c3751213009@nixpkgs.nixlore.dev>
In-Reply-To: <480120@nixpkgs.nixlore.dev>
References: <480120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480120#issuecomment-3751213009
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480120`
Commit: [`74f64dbc195f903fb958e9e9f758dbb8d2b6771d`](https://github.com/NixOS/nixpkgs/commit/74f64dbc195f903fb958e9e9f758dbb8d2b6771d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74f64dbc195f903fb958e9e9f758dbb8d2b6771d..pull/480120/head))
Merge: [`b4603398542e225f11f5f477e8a99e5f4fb9aa00`](https://github.com/NixOS/nixpkgs/commit/b4603398542e225f11f5f477e8a99e5f4fb9aa00)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/21006267373

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hatchet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hatchet

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hatchet

---

Error logs: `x86_64-darwin`

hatchet
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-14977-369458849/ in /nix/store/5kl7raw4b4ql8hhhnh9k8pfypvl2fbrs-hatchet-0.8.10...
patching script interpreter paths in /nix/store/5kl7raw4b4ql8hhhnh9k8pfypvl2fbrs-hatchet-0.8.10
stripping (with command strip and flags -S) in  /nix/store/5kl7raw4b4ql8hhhnh9k8pfypvl2fbrs-hatchet-0.8.10/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.8.10 in the output of the command /nix/store/5kl7raw4b4ql8hhhnh9k8pfypvl2fbrs-hatchet-0.8.10/bin/hatchet --help
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x713
Did not find version 0.8.10 in the output of the command /nix/store/5kl7raw4b4ql8hhhnh9k8pfypvl2fbrs-hatchet-0.8.10/bin/hatchet --version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x713</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hatchet

---

Error logs: `aarch64-darwin`

hatchet
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6759-2566130731/ in /nix/store/3kwqrpl47r5vz2sfx18g7n55jx8frhcs-hatchet-0.8.10...
patching script interpreter paths in /nix/store/3kwqrpl47r5vz2sfx18g7n55jx8frhcs-hatchet-0.8.10
stripping (with command strip and flags -S) in  /nix/store/3kwqrpl47r5vz2sfx18g7n55jx8frhcs-hatchet-0.8.10/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.8.10 in the output of the command /nix/store/3kwqrpl47r5vz2sfx18g7n55jx8frhcs-hatchet-0.8.10/bin/hatchet --help
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x5b8
Did not find version 0.8.10 in the output of the command /nix/store/3kwqrpl47r5vz2sfx18g7n55jx8frhcs-hatchet-0.8.10/bin/hatchet --version
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x5b8</pre>
