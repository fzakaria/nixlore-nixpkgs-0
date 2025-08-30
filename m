From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.anthropic.claude-code: init at 1.0.98
Date: Sat, 30 Aug 2025 13:40:19 +0000
Message-ID: <438595.rc2311947259@nixpkgs.nixlore.dev>
In-Reply-To: <438595.rc2311926963@nixpkgs.nixlore.dev>
References: <438595@nixpkgs.nixlore.dev> <438595.rc2311926963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438595#discussion_r2311947259
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  claude-code,
> +  vscode-utils,
> +}:
> +vscode-utils.buildVscodeExtension (finalAttrs: {
> +  pname = "claude-code";
> +  inherit (claude-code) version;
> +
> +  vscodeExtPublisher = "Anthropic";

No, publisher is `Anthropic`
see file `result/share/vscode/extensions/anthropic.claude-code/package.json`

```json
{
  "name": "claude-code",
  "displayName": "Claude Code for VSCode",
  "description": "Claude Code for VS Code: Harness the power of Claude Code without leaving your IDE",
  "version": "1.0.96",
  "publisher": "Anthropic",
  "license": "MIT",
}
```
