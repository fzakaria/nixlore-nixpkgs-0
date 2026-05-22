From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: rename to antigravity-ide; 1.23.2 -> 2.1.1
Date: Fri, 22 May 2026 09:03:04 +0000
Message-ID: <522168.c4517245756@nixpkgs.nixlore.dev>
In-Reply-To: <522168@nixpkgs.nixlore.dev>
References: <522168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522168#issuecomment-4517245756
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522168`
Commit: [`da23e1455420389731fc6b9b757dd3608db9ee25`](https://github.com/NixOS/nixpkgs/commit/da23e1455420389731fc6b9b757dd3608db9ee25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da23e1455420389731fc6b9b757dd3608db9ee25..pull/522168/head))
Merge: [`8d4e798bccdc4aadfe20700aedeb41542d180d4f`](https://github.com/NixOS/nixpkgs/commit/8d4e798bccdc4aadfe20700aedeb41542d180d4f)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26277506997

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- antigravity-ide
- antigravity-ide-fhs
- code-cursor
- code-cursor-fhs
- kiro
- kiro-fhs
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- windsurf

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- antigravity-ide
- antigravity-ide-fhs
- code-cursor
- code-cursor-fhs
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kiro

  :white_check_mark: 6 packages built:

- antigravity-ide
- code-cursor
- vscode
- vscode-with-extensions
- vscodium
- windsurf

---

kiro
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0ryfvx3q8yhw4m37hpmj0ik1rb5jb5yb-kiro-ide-0.12.200-stable-darwin-x64.dmg
do not know how to unpack source archive /nix/store/0ryfvx3q8yhw4m37hpmj0ik1rb5jb5yb-kiro-ide-0.12.200-stable-darwin-x64.dmg</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kiro

  :white_check_mark: 6 packages built:

- antigravity-ide
- code-cursor
- vscode
- vscode-with-extensions
- vscodium
- windsurf

---

kiro
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rxxgs0kb2j95h58c8qlddqv2izqcnql1-kiro-ide-0.12.200-stable-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/rxxgs0kb2j95h58c8qlddqv2izqcnql1-kiro-ide-0.12.200-stable-darwin-arm64.dmg</pre>
