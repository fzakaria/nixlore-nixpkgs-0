From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-acp: 0.16.1 -> 0.21.0, rename to claude-agent-acp
Date: Tue, 24 Mar 2026 18:49:44 +0000
Message-ID: <499357.rc2983627716@nixpkgs.nixlore.dev>
In-Reply-To: <499357.patch.36a560410203@nixpkgs.nixlore.dev>
References: <499357@nixpkgs.nixlore.dev> <499357.patch.36a560410203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499357#discussion_r2983627716
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -78,6 +78,7 @@ mapAliases {
>    "@webassemblyjs/wast-refmt-1.11.1" = pkgs.wast-refmt; # Added 2025-11-06
>    "@withgraphite/graphite-cli" = pkgs.graphite-cli; # added 2024-01-25
>    "@yaegassy/coc-nginx" = pkgs.coc-nginx; # Added 2025-11-08
> +  "@zed-industries/claude-code-acp" = pkgs.claude-agent-acp; # Added 2026-03-12

This was never a package in `nodePackages` to begin with, and should have never been added here because of that(since this is only for packages that **were** in `nodePackages` previously but have been removed, especially because the package set has been getting removed for several releases now. Why was this PR merged with this change @SuperSandro2000 ?
