From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.1.25 -> 1.1.30
Date: Thu, 22 Jan 2026 01:30:46 +0000
Message-ID: <482473.c3781995215@nixpkgs.nixlore.dev>
In-Reply-To: <482473@nixpkgs.nixlore.dev>
References: <482473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482473#issuecomment-3781995215
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482473`
Commit: [`90d56006cadbd472ed06fcc54b6e5106072dae62`](https://github.com/NixOS/nixpkgs/commit/90d56006cadbd472ed06fcc54b6e5106072dae62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90d56006cadbd472ed06fcc54b6e5106072dae62..pull/482473/head))
Merge: [`a2dcc6a8f23182bd9c361f4ca9850e4bab9de2e5`](https://github.com/NixOS/nixpkgs/commit/a2dcc6a8f23182bd9c361f4ca9850e4bab9de2e5)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21232234907

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opencode

---

Error logs: `x86_64-linux`

opencode
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/j95ds02lvykcvgmsbv5bqc35mry7h7qh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/816rw03vxi93qb2hr6g13hhj823ylrsg-relax-bun-version-check.patch
patching file packages/script/src/index.ts
Hunk #1 FAILED at 10.
1 out of 1 hunk FAILED -- saving rejects to file packages/script/src/index.ts.rej</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencode

---

Error logs: `aarch64-linux`

opencode
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/j95ds02lvykcvgmsbv5bqc35mry7h7qh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/816rw03vxi93qb2hr6g13hhj823ylrsg-relax-bun-version-check.patch
patching file packages/script/src/index.ts
Hunk #1 FAILED at 10.
1 out of 1 hunk FAILED -- saving rejects to file packages/script/src/index.ts.rej</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode

---

Error logs: `aarch64-darwin`

opencode
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/j95ds02lvykcvgmsbv5bqc35mry7h7qh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/816rw03vxi93qb2hr6g13hhj823ylrsg-relax-bun-version-check.patch
patching file packages/script/src/index.ts
Hunk #1 FAILED at 10.
1 out of 1 hunk FAILED -- saving rejects to file packages/script/src/index.ts.rej</pre>
