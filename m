From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.anthropic.claude-code: init at 1.0.98
Date: Sat, 30 Aug 2025 12:39:01 +0000
Message-ID: <438595.rc2311926915@nixpkgs.nixlore.dev>
In-Reply-To: <438595.patch.935b03539809@nixpkgs.nixlore.dev>
References: <438595@nixpkgs.nixlore.dev> <438595.patch.935b03539809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438595#discussion_r2311926915
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = "${claude-code}/lib/node_modules/@anthropic-ai/claude-code/vendor/claude-code.vsix";
> +
> +  unpackPhase = ''
> +    unzip $src
> +  '';
> +
> +  meta = {
> +    description = "Claude Code for VS Code: Harness the power of Claude Code without leaving your IDE";

```suggestion
    description = "Harness the power of Claude Code without leaving your IDE";
```
