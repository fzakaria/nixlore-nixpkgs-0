From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildVscode: replace glibc.bin with getconf
Date: Mon, 13 Apr 2026 10:28:04 +0000
Message-ID: <509497.c4235679451@nixpkgs.nixlore.dev>
In-Reply-To: <509497@nixpkgs.nixlore.dev>
References: <509497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509497#issuecomment-4235679451
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509497`
Commit: `051da568320af663533b070b3affe2b775114752`

---
### `x86_64-darwin`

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
### `aarch64-darwin`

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
unpacking source archive /nix/store/v33l7nv06fhqzl96y873575ya2zg2f8v-kiro-ide-0.11.107-stable-darwin-x64.dmg
do not know how to unpack source archive /nix/store/v33l7nv06fhqzl96y873575ya2zg2f8v-kiro-ide-0.11.107-stable-darwin-x64.dmg</pre>

---

Error logs: `aarch64-darwin`

kiro
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/j3862lsp0xcyljlrhzkxv7x1wapg2rbp-kiro-ide-0.11.107-stable-darwin-arm64.dmg
do not know how to unpack source archive /nix/store/j3862lsp0xcyljlrhzkxv7x1wapg2rbp-kiro-ide-0.11.107-stable-darwin-arm64.dmg</pre>
