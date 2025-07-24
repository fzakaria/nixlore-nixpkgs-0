From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 5.7.0 -> 5.7.1
Date: Thu, 24 Jul 2025 21:37:19 +0000
Message-ID: <427932.c3115056335@nixpkgs.nixlore.dev>
In-Reply-To: <427932@nixpkgs.nixlore.dev>
References: <427932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427932#issuecomment-3115056335
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427932`

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/16508141377

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- holos
- kustomize

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- holos
- kustomize

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- holos

  :white_check_mark: 1 package built:

- kustomize

---

Error logs: `x86_64-darwin`

holos
<pre>@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1lcvfxvyfjq8pz3a9z131h0a3cm4nhhl-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/holos
buildPhase completed in 3 minutes 0 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-holos-0.104.1.drv-13860-2769972047/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/holos-run/holos/cmd/holos	7.122s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- holos

  :white_check_mark: 1 package built:

- kustomize

---

Error logs: `aarch64-darwin`

holos
<pre>source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd/holos
buildPhase completed in 1 minutes 10 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/nix/build/nix-build-holos-0.104.1.drv-45501-828236315/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/holos-run/holos/cmd/holos	0.055s
FAIL</pre>
