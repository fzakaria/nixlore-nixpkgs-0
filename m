From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.42crunch.vscode-openapi: fix meta.changelog url
Date: Tue, 28 Apr 2026 20:23:35 +0000
Message-ID: <514168.rc3156959906@nixpkgs.nixlore.dev>
In-Reply-To: <514168.patch.3c30eb1453d9@nixpkgs.nixlore.dev>
References: <514168@nixpkgs.nixlore.dev> <514168.patch.3c30eb1453d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514168#discussion_r3156959906
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -93,7 +93,7 @@ let
>            hash = "sha256-nV7RZpDd+15YmINKrFSIlFurC955bnE4A8esrKWYVnE=";
>          };
>          meta = {
> -          changelog = "https://marketplace.visualstudio.com/items/42Crunch.vscode-openapi/changelog";
> +          changelog = "https://github.com/42Crunch/vscode-openapi/blob/v${mktplcRef.version}/CHANGELOG.md";

Current this causes a `error: undefined variable 'mktplcRef'`
