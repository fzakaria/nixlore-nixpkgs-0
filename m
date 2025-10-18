From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Sat, 18 Oct 2025 00:21:43 +0000
Message-ID: <452817.c3417559402@nixpkgs.nixlore.dev>
In-Reply-To: <452817@nixpkgs.nixlore.dev>
References: <452817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452817#issuecomment-3417559402
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452817`
Commit: [`349594b6f08268265cd5782098b3a0228aef102d`](https://github.com/NixOS/nixpkgs/commit/349594b6f08268265cd5782098b3a0228aef102d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/349594b6f08268265cd5782098b3a0228aef102d..pull/452817/head))
Merge: [`35502df5bca25d6cc4aec8e42692ad1cb22f9ba3`](https://github.com/NixOS/nixpkgs/commit/35502df5bca25d6cc4aec8e42692ad1cb22f9ba3)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18607787637

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- reaper-sws-extension
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- reaper-sws-extension
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaper-sws-extension

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

reaper-sws-extension
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: missing file operand
Try &#x27;install --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- reaper-sws-extension

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

reaper-sws-extension
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: missing file operand
Try &#x27;install --help&#x27; for more information.</pre>
