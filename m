From: "enzuru" <enzuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-acp: 0.16.1 -> 0.21.0, rename to claude-agent-acp
Date: Tue, 24 Mar 2026 19:25:35 +0000
Message-ID: <499357.rc2983807386@nixpkgs.nixlore.dev>
In-Reply-To: <499357.rc2983627716@nixpkgs.nixlore.dev>
References: <499357@nixpkgs.nixlore.dev> <499357.rc2983627716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499357#discussion_r2983807386
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -78,6 +78,7 @@ mapAliases {
>    "@webassemblyjs/wast-refmt-1.11.1" = pkgs.wast-refmt; # Added 2025-11-06
>    "@withgraphite/graphite-cli" = pkgs.graphite-cli; # added 2024-01-25
>    "@yaegassy/coc-nginx" = pkgs.coc-nginx; # Added 2025-11-08
> +  "@zed-industries/claude-code-acp" = pkgs.claude-agent-acp; # Added 2026-03-12

Thank you, I think I see my mistake now @pyrox0 : since it's technically a "node package" in the literal sense I mistook it for belong to the `nodePackages` catalogue. Is there another place I should have put this alias? More than happy to open up a second PR.
