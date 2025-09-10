From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 1.0.109 -> 1.0.110
Date: Wed, 10 Sep 2025 14:33:52 +0000
Message-ID: <441678.c3275262927@nixpkgs.nixlore.dev>
In-Reply-To: <441678@nixpkgs.nixlore.dev>
References: <441678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441678#issuecomment-3275262927
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441678`
Commit: `3427ecfd6e9bee2e9c677b6ecb4b7d9252c1df31`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vscode-extensions.anthropic.claude-code

  :white_check_mark: 1 package built:

- claude-code

---

Error logs: `x86_64-linux`

vscode-extensions.anthropic.claude-code
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unzip:  cannot find or open /nix/store/1z2mx25n2smg57nwjj0i20bxn6ccmcbs-claude-code-1.0.110/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix, /nix/store/1z2mx25n2smg57nwjj0i20bxn6ccmcbs-claude-code-1.0.110/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix.zip or /nix/store/1z2mx25n2smg57nwjj0i20bxn6ccmcbs-claude-code-1.0.110/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix.ZIP.</pre>
