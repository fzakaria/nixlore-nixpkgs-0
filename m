From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscode: init
Date: Fri, 23 Jan 2026 16:16:21 +0000
Message-ID: <474458.c3791036267@nixpkgs.nixlore.dev>
In-Reply-To: <474458@nixpkgs.nixlore.dev>
References: <474458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474458#issuecomment-3791036267
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474458`
Commit: [`e157104d21f0818309cd789057768b8d104ae9e3`](https://github.com/NixOS/nixpkgs/commit/e157104d21f0818309cd789057768b8d104ae9e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e157104d21f0818309cd789057768b8d104ae9e3..pull/474458/head))
Merge: [`f57dd2cdac75199e38957eaac1f6d7428c21f112`](https://github.com/NixOS/nixpkgs/commit/f57dd2cdac75199e38957eaac1f6d7428c21f112)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21291659800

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
unpacking source archive /nix/store/a696k0w6z0icddp39clm2vsnz2b90lkq-kiro-ide-0.8.140-stable-darwin-x64.dmg
do not know how to unpack source archive /nix/store/a696k0w6z0icddp39clm2vsnz2b90lkq-kiro-ide-0.8.140-stable-darwin-x64.dmg</pre>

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
unpacking source archive /nix/store/24gdc1xzfsianw5nbcv92nsx625yqawn-kiro-ide-0.8.140-stable-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/24gdc1xzfsianw5nbcv92nsx625yqawn-kiro-ide-0.8.140-stable-darwin-arm64.dmg</pre>
