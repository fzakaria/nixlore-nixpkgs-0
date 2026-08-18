From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Tue, 18 Aug 2026 07:09:23 +0000
Message-ID: <552442.rc3801796323@nixpkgs.nixlore.dev>
In-Reply-To: <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev> <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#discussion_r3801796323
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -69,6 +69,7 @@ let
>      #       plugin   = vimPlugins.grug-far-nvim;
>      #       config   = "let g:grug_far = { 'startInInsertMode': v:false }";
>      #       optional = false;
> +    #       type     = "viml";

viml is the default so it's kinda misleading as this line would be optional, it should be set to lua (and config updated accordingly).
