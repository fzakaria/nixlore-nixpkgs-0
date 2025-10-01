From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nodePackages,vimPlugins}.coc-rls: drop
Date: Wed, 01 Oct 2025 15:26:36 +0000
Message-ID: <447754.rc2395015594@nixpkgs.nixlore.dev>
In-Reply-To: <447754.patch.49997e1c8e6a@nixpkgs.nixlore.dev>
References: <447754@nixpkgs.nixlore.dev> <447754.patch.49997e1c8e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447754#discussion_r2395015594
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -42,6 +42,7 @@ mapAliases (
>      blueballs-neovim = throw "`blueballs-neovim` has been removed"; # added 2025-06-17
>      BufOnly = BufOnly-vim;
>      calendar = calendar-vim;
> +    coc-rls = throw "coc-rls has been removed, as rls has been archived since 2022. You should use coc-rust-analyzer instead, as rust-analyzer is maintained."; # addedd 2025-10-01

I don't see it as actually archived, but indeed hasn't had updates since then. https://github.com/neoclide/coc-rls
