From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.42crunch.vscode-openapi: fix meta.changelog url
Date: Tue, 28 Apr 2026 20:19:39 +0000
Message-ID: <514168.rc3156937104@nixpkgs.nixlore.dev>
In-Reply-To: <514168.rc3149984047@nixpkgs.nixlore.dev>
References: <514168@nixpkgs.nixlore.dev> <514168.rc3149984047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514168#discussion_r3156937104
X-GitHub-Login: benhiemer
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

Thanks for your suggestion. Done.
