From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vscode extensions
Date: Tue, 09 Sep 2025 18:38:55 +0000
Message-ID: <441298.rc2334453615@nixpkgs.nixlore.dev>
In-Reply-To: <441298.rc2331331638@nixpkgs.nixlore.dev>
References: <441298@nixpkgs.nixlore.dev> <441298.rc2331331638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441298#discussion_r2334453615
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1084,6 +1084,19 @@ let
>          };
>        };
>  
> +      congyiwu.vscode-jupytext = buildVscodeMarketplaceExtension {

Done. Also added some more meta per the README requests, thx for the link
