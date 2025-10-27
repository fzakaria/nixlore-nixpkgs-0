From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rokoroku.vscode-theme-darcula: init at 1.2.3
Date: Mon, 27 Oct 2025 11:09:57 +0000
Message-ID: <456157.rc2465266220@nixpkgs.nixlore.dev>
In-Reply-To: <456157.patch.06f1fed758f2@nixpkgs.nixlore.dev>
References: <456157@nixpkgs.nixlore.dev> <456157.patch.06f1fed758f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456157#discussion_r2465266220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3927,6 +3927,22 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vscode-theme-darcula";
> +          publisher = "rokoroku";
> +          version = "1.2.3";
> +          hash = "sha256-tlI+3DyDPo9tTOVTrEHoOtVTnEYSjgu9wojTXmEvv4E=";
> +        };
> +        meta = {
> +          description = "A theme extension for VS Code based on Darcula theme from Jetbrains IDEs";

```suggestion
          description = "Theme extension for VS Code based on Darcula theme from Jetbrains IDEs";
```
