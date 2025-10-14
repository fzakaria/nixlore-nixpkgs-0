From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devShellTools.unstructuredDerivationInputEnv: Match passAsFile basename"
Date: Tue, 14 Oct 2025 16:57:48 +0000
Message-ID: <451929.c3402817749@nixpkgs.nixlore.dev>
In-Reply-To: <451929@nixpkgs.nixlore.dev>
References: <451929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451929#issuecomment-3402817749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it would maybe make sense to actually run these tests before merge, too :D

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451929`
Commit: `7adcc4d90c5997aa312236de0eee7e1a31c3391b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.unstructuredDerivationInputEnv

  :white_check_mark: 2 packages built:

- tests.devShellTools.nixos
- tests.devShellTools.valueToString

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.unstructuredDerivationInputEnv

  :white_check_mark: 2 packages built:

- tests.devShellTools.nixos
- tests.devShellTools.valueToString

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tests.devShellTools.unstructuredDerivationInputEnv

  :white_check_mark: 1 package built:

- tests.devShellTools.valueToString

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.devShellTools.unstructuredDerivationInputEnv

  :white_check_mark: 1 package built:

- tests.devShellTools.valueToString

---

Error logs: `x86_64-linux`

tests.devShellTools.unstructuredDerivationInputEnv
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
checking attribute aPackageAttrSet...
checking attribute anAnAlternateOutput...
checking attribute anOutPath...
checking attribute boolFalse...
checking attribute boolTrue...
checking attribute foo...
checking attribute list...
checking attribute one...
checking attribute passAsFile...
checking attribute pathDefaultNix...
checking attribute stringWithDep...
/nix/store/87ds8jf53m7n8xscxgkfgwcc8dyj1qki-stdenv-linux/setup: eval: line 1789: syntax error: unexpected end of file from `(' command on line 1780</pre>

---

Error logs: `aarch64-linux`

tests.devShellTools.unstructuredDerivationInputEnv
<pre>@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
checking attribute aPackageAttrSet...
checking attribute anAnAlternateOutput...
checking attribute anOutPath...
checking attribute boolFalse...
checking attribute boolTrue...
checking attribute foo...
checking attribute list...
checking attribute one...
checking attribute passAsFile...
checking attribute pathDefaultNix...
checking attribute stringWithDep...
/nix/store/3hinhazfa9ba69id3hz5nliska3c88k5-stdenv-linux/setup: eval: line 1789: syntax error: unexpected end of file from `(' command on line 1780</pre>

---

Error logs: `x86_64-darwin`

tests.devShellTools.unstructuredDerivationInputEnv
<pre>https://temp-cache.nix-community.org/b0x8a4m4j7afmka1qsz6806fcd0lcmb0.narinfo
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
checking attribute aPackageAttrSet...
checking attribute anAnAlternateOutput...
checking attribute anOutPath...
checking attribute boolFalse...
checking attribute boolTrue...
checking attribute foo...
checking attribute list...
checking attribute one...
checking attribute passAsFile...
checking attribute pathDefaultNix...
checking attribute stringWithDep...
/nix/store/5rpxxccsc0ij33wq2lax63f1fr3xnm8j-stdenv-darwin/setup: eval: line 1797: syntax error: unexpected end of file from `(' command on line 1788</pre>

---

Error logs: `aarch64-darwin`

tests.devShellTools.unstructuredDerivationInputEnv
<pre>@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
checking attribute aPackageAttrSet...
checking attribute anAnAlternateOutput...
checking attribute anOutPath...
checking attribute boolFalse...
checking attribute boolTrue...
checking attribute foo...
checking attribute list...
checking attribute one...
checking attribute passAsFile...
checking attribute pathDefaultNix...
checking attribute stringWithDep...
/nix/store/qi9g4qs1cx0yalsivaa7j5jj6xz5n3af-stdenv-darwin/setup: eval: line 1797: syntax error: unexpected end of file from `(' command on line 1788</pre>
