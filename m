From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 11:03:15 +0000
Message-ID: <482591.c3783801398@nixpkgs.nixlore.dev>
In-Reply-To: <482591@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#issuecomment-3783801398
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482591`
Commit: [`309690df165e99d99160ab45553e63d963f46189`](https://github.com/NixOS/nixpkgs/commit/309690df165e99d99160ab45553e63d963f46189) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/309690df165e99d99160ab45553e63d963f46189..pull/482591/head))
Merge: [`50828017005b2e9d6eb4427cbabe9e67a7e2064c`](https://github.com/NixOS/nixpkgs/commit/50828017005b2e9d6eb4427cbabe9e67a7e2064c)

Logs: https://github.com/markus1189/nixpkgs-review-gha/actions/runs/21245699947

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- claude-code
- vscode-extensions.anthropic.claude-code

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- claude-code
- vscode-extensions.anthropic.claude-code

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- claude-code
- vscode-extensions.anthropic.claude-code

---

Error logs: `x86_64-darwin`

claude-code
<pre>Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-10799-3020395284/ in /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15...
patching script interpreter paths in /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15
/nix/store/fxqxzxs9srgmkh61s0nylyfnlgvgiyav-cctools-1010.6/bin/install_name_tool: warning: changes being made to the file will invalidate the code signature in: /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15/bin/.claude-wrapped
adding code signature flag CodeSignatureFlags(LINKER_SIGNED) to main signing target
signing /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15/bin/.claude-wrapped in place
signing /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15/bin/.claude-wrapped as a Mach-O binary
setting binary identifier to
parsing Mach-O
writing Mach-O to /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15/bin/.claude-wrapped
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.1.15 in the output of the command /nix/store/q7409663w63kg34z4aff8g3965dafxgn-claude-code-2.1.15/bin/claude --version
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.6/bun-darwin-x64-baseline.zip
error: Invalid DNS result order.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- claude-code
- vscode-extensions.anthropic.claude-code
