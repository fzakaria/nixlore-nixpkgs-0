From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscode: init
Date: Sun, 11 Jan 2026 17:32:23 +0000
Message-ID: <474458.c3735134646@nixpkgs.nixlore.dev>
In-Reply-To: <474458@nixpkgs.nixlore.dev>
References: <474458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474458#issuecomment-3735134646
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474458`
Commit: [`1df014da7cb01052b35251b6e944d7ae47fb03b9`](https://github.com/NixOS/nixpkgs/commit/1df014da7cb01052b35251b6e944d7ae47fb03b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1df014da7cb01052b35251b6e944d7ae47fb03b9..pull/474458/head))
Merge: [`ec696574dfab2df38a669e08f7a14e976397a8dd`](https://github.com/NixOS/nixpkgs/commit/ec696574dfab2df38a669e08f7a14e976397a8dd)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/20898558900

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- antigravity
- antigravity-fhs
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

- antigravity
- antigravity-fhs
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

- antigravity
- code-cursor
- vscode
- vscode-with-extensions
- vscodium
- windsurf

---

Error logs: `x86_64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/x4nwa180qrr15qlbw7k3919zlhyhby7g-kiro-ide-0.8.0-stable-darwin-x64.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/x4nwa180qrr15qlbw7k3919zlhyhby7g-kiro-ide-0.8.0-stable-darwin-x64.dmg</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kiro

  :white_check_mark: 6 packages built:

- antigravity
- code-cursor
- vscode
- vscode-with-extensions
- vscodium
- windsurf

---

Error logs: `aarch64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/v0zdhsqsjykdpc7zwzbnywppm3sq6w18-kiro-ide-0.8.0-stable-darwin-arm64.dmg
error: only HFS file systems are supported.
do not know how to unpack source archive /nix/store/v0zdhsqsjykdpc7zwzbnywppm3sq6w18-kiro-ide-0.8.0-stable-darwin-arm64.dmg</pre>
