From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.mixRelease: symlink mixFodDeps with MIX_DEPS_PATH
Date: Wed, 20 Aug 2025 02:26:43 +0000
Message-ID: <434632.c3203943054@nixpkgs.nixlore.dev>
In-Reply-To: <434632@nixpkgs.nixlore.dev>
References: <434632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434632#issuecomment-3203943054
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434632`

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17086533916

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- akkoma
- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beam28Packages.ex_doc
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- beamMinimal28Packages.ex_doc
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- lexical
- livebook
- next-ls
- plausible
- protoc-gen-elixir

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- akkoma
- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beam28Packages.ex_doc
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- beamMinimal28Packages.ex_doc
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- lexical
- livebook
- next-ls
- plausible
- protoc-gen-elixir

---
### `x86_64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beam28Packages.ex_doc
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- beamMinimal28Packages.ex_doc
- livebook
- next-ls
- plausible
- protoc-gen-elixir

  :white_check_mark: 2 packages built:

- akkoma
- lexical

---

Error logs: `x86_64-darwin`

beam26Packages.ex_doc
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fk3bkyqgwc2mr24xxmz0in7pwgf79qa5-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

livebook
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/acqd8d8hhqkrcgvg9gwihpv805hspjky-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

next-ls
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/218w9qjikm4wd3zrl7pmirjhp1zgld0c-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

plausible
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w8ffdla3glr4dkbkclkcc9nd0dw18kkn-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

protoc-gen-elixir
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/893hsr3fx91dg11dr4fz6h4xabc06i69-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beam28Packages.ex_doc
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- beamMinimal28Packages.ex_doc
- livebook
- next-ls
- plausible
- protoc-gen-elixir

  :white_check_mark: 2 packages built:

- akkoma
- lexical

---

Error logs: `aarch64-darwin`

beam26Packages.ex_doc
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fk3bkyqgwc2mr24xxmz0in7pwgf79qa5-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

livebook
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/acqd8d8hhqkrcgvg9gwihpv805hspjky-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

next-ls
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/218w9qjikm4wd3zrl7pmirjhp1zgld0c-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

plausible
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w8ffdla3glr4dkbkclkcc9nd0dw18kkn-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

protoc-gen-elixir
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/893hsr3fx91dg11dr4fz6h4xabc06i69-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>
