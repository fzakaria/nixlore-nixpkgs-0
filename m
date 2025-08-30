From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.anthropic.claude-code: init at 1.0.98
Date: Sat, 30 Aug 2025 13:50:27 +0000
Message-ID: <438595.rc2311951019@nixpkgs.nixlore.dev>
In-Reply-To: <438595.rc2311926963@nixpkgs.nixlore.dev>
References: <438595@nixpkgs.nixlore.dev> <438595.rc2311926963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438595#discussion_r2311951019
X-GitHub-Login: ghost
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

but https://marketplace.visualstudio.com/publishers/anthropic. I'm not very familiar with this.
