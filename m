From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: Fix RiscV cross-compile
Date: Sun, 12 Oct 2025 20:02:03 +0000
Message-ID: <447495.c3395307011@nixpkgs.nixlore.dev>
In-Reply-To: <447495@nixpkgs.nixlore.dev>
References: <447495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447495#issuecomment-3395307011
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447495`
Commit: [`24c7e1f96053b25e95198e6cc8a3a41f8031b110`](https://github.com/NixOS/nixpkgs/commit/24c7e1f96053b25e95198e6cc8a3a41f8031b110) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24c7e1f96053b25e95198e6cc8a3a41f8031b110..pull/447495/head))
Merge: [`0d8cd95ce474a7ea2b5f223b4064052e07af6cf3`](https://github.com/NixOS/nixpkgs/commit/0d8cd95ce474a7ea2b5f223b4064052e07af6cf3)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18448707743

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plausible

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- plausible

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- plausible

---

Error logs: `x86_64-darwin`

plausible
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/w8ffdla3glr4dkbkclkcc9nd0dw18kkn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- plausible

---

Error logs: `aarch64-darwin`

plausible
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/w8ffdla3glr4dkbkclkcc9nd0dw18kkn-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>
