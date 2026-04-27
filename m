From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.42crunch.vscode-openapi: fix meta.changelog url
Date: Mon, 27 Apr 2026 20:27:30 +0000
Message-ID: <514168.rc3149984047@nixpkgs.nixlore.dev>
In-Reply-To: <514168.patch.3c30eb1453d9@nixpkgs.nixlore.dev>
References: <514168@nixpkgs.nixlore.dev> <514168.patch.3c30eb1453d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514168#discussion_r3149984047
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
> +          changelog = "https://github.com/42Crunch/vscode-openapi/blob/master/CHANGELOG.md";

Can we make this link use `${version}` instead of going to mater?

- https://github.com/42Crunch/vscode-openapi/blob/4.40.0/CHANGELOG.md
