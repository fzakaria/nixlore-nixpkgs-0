From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 1.0.109 -> 1.0.113
Date: Sat, 13 Sep 2025 16:26:31 +0000
Message-ID: <442309.c3288598240@nixpkgs.nixlore.dev>
In-Reply-To: <442309@nixpkgs.nixlore.dev>
References: <442309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442309#issuecomment-3288598240
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442309`
Commit: `5e0a32fe61ba8056d0a5222387aff4a8eb145c7c`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vscode-extensions.anthropic.claude-code

  :white_check_mark: 1 package built:

- claude-code

---

Error logs: `aarch64-darwin`

vscode-extensions.anthropic.claude-code
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unzip:  cannot find or open /nix/store/7gy0r7sw1phsn38cb985618ssfibsqqi-claude-code-1.0.113/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix, /nix/store/7gy0r7sw1phsn38cb985618ssfibsqqi-claude-code-1.0.113/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix.zip or /nix/store/7gy0r7sw1phsn38cb985618ssfibsqqi-claude-code-1.0.113/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix.ZIP.</pre>
