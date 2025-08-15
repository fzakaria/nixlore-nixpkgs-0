From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.anthropic.claude-code: init at 1.0.79
Date: Fri, 15 Aug 2025 20:26:24 +0000
Message-ID: <433699.rc2279827551@nixpkgs.nixlore.dev>
In-Reply-To: <433699.patch.a1bc53007187@nixpkgs.nixlore.dev>
References: <433699@nixpkgs.nixlore.dev> <433699.patch.a1bc53007187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433699#discussion_r2279827551
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    name = "claude-code";
> +    publisher = "anthropic";
> +    version = "1.0.79";
> +    hash = "sha256-/hAIBbQCuvV9PkKZxDLZ8UxHQ9zJLhl09sg6VHXBdwI=";
> +  };
> +  meta = {
> +    changelog = "https://marketplace.visualstudio.com/items/anthropic.claude-code";
> +    description = "Claude Code for VS Code: Harness the power of Claude Code without leaving your IDE";

[nitpick] The description contains redundant wording with 'Claude Code' mentioned twice. Consider revising to 'Claude for VS Code: Harness the power of Claude without leaving your IDE' for clarity.
```suggestion
    description = "Claude for VS Code: Harness the power of Claude without leaving your IDE";
```
