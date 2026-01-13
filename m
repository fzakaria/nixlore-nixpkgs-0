From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.anthropic.claude-code: Bundle Claude Code CLI
Date: Tue, 13 Jan 2026 10:09:26 +0000
Message-ID: <478565.rc2685718339@nixpkgs.nixlore.dev>
In-Reply-To: <478565.patch.56b6daa21dad@nixpkgs.nixlore.dev>
References: <478565@nixpkgs.nixlore.dev> <478565.patch.56b6daa21dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478565#discussion_r2685718339
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
> @@ -11,6 +12,11 @@ vscode-utils.buildVscodeMarketplaceExtension {
>      hash = "sha256-UH4f3SZbKQTJS4w0AsZMLpmHg0+kyUYZkHOzy2R5Amo=";
>    };
>  
> +  postInstall = ''
> +    rm -f "$out/$installPrefix/resources/native-binary/claude"*

Why the `*` at the end?
