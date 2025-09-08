From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vscode extensions
Date: Mon, 08 Sep 2025 20:42:13 +0000
Message-ID: <441298.rc2331331638@nixpkgs.nixlore.dev>
In-Reply-To: <441298.patch.eff8cb3bffa1@nixpkgs.nixlore.dev>
References: <441298@nixpkgs.nixlore.dev> <441298.patch.eff8cb3bffa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441298#discussion_r2331331638
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1084,6 +1084,19 @@ let
>          };
>        };
>  
> +      congyiwu.vscode-jupytext = buildVscodeMarketplaceExtension {

When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`, e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.

Source: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md
