From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Tue, 28 Oct 2025 14:39:00 +0000
Message-ID: <456468.rc2469840724@nixpkgs.nixlore.dev>
In-Reply-To: <456468.r3389138488@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev> <456468.r3389138488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#discussion_r2469840724
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -719,6 +719,14 @@ mapAliases {
> [...]
> +  kakounePlugins.kak-auto-pairs = kakounePlugins.auto-pairs-kak; # added 2021-01-04
> +  kakounePlugins.kak-buffers = kakounePlugins.kakoune-buffers; # added 2021-01-04
> +  kakounePlugins.kak-byline = kakounePlugins.byline-kak; # added 2023-10-22
> +  kakounePlugins.kak-fzf = kakounePlugins.fzf-kak; # added 2021-01-04
> +  kakounePlugins.kak-lsp = kakounePlugins.kakoune-lsp; # added 2024-04-01
> +  kakounePlugins.kak-powerline = kakounePlugins.powerline-kak; # added 2021-01-04
> +  kakounePlugins.kak-prelude = kakounePlugins.prelude-kak; # added 2021-01-04
> +  kakounePlugins.kak-vertical-selection = kakounePlugins.kakoune-vertical-selection; # added 2021-01-04

This won't work as expected. Doing this will remove all existing `kakounePlugins`. You can't move things to do the top like that.
