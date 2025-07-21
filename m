From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-06-27 -> 0-unstable-2025-07-17
Date: Mon, 21 Jul 2025 12:57:31 +0000
Message-ID: <427118.c3096694641@nixpkgs.nixlore.dev>
In-Reply-To: <427118@nixpkgs.nixlore.dev>
References: <427118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427118#issuecomment-3096694641
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427118 --package postgresqlPackages.omnigres.tests`
Commit: `46f931dca240075d5d9c168c7dcfbae3ed2aeec0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresqlPackages.omnigres.tests.extension

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresqlPackages.omnigres.tests.extension

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- postgresqlPackages.omnigres.tests.extension

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- postgresqlPackages.omnigres.tests.extension

---

Error logs: `x86_64-linux`

postgresqlPackages.omnigres.tests.extension
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
/nix/store/04xc8i3h5qvbl17fm6dw9dfk3ls0fi5b-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

---

Error logs: `aarch64-linux`

postgresqlPackages.omnigres.tests.extension
<pre>https://cache.nixos.org/ivswal4apmgnhgmfklqyqpj68gnjlzwv.narinfo
https://nix-community.cachix.org/ivswal4apmgnhgmfklqyqpj68gnjlzwv.narinfo
https://temp-cache.nix-community.org/ivswal4apmgnhgmfklqyqpj68gnjlzwv.narinfo
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
no Makefile or custom buildPhase, doing nothing
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
/nix/store/acnrn6sjipn0g53hkp93l83rzxd49bj2-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>
