From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.screensaver-nvim: init at 0-unstable-2026-03-02
Date: Tue, 03 Mar 2026 21:42:30 +0000
Message-ID: <496287.rc2880628626@nixpkgs.nixlore.dev>
In-Reply-To: <496287.rc2880384840@nixpkgs.nixlore.dev>
References: <496287@nixpkgs.nixlore.dev> <496287.rc2880384840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496287#discussion_r2880628626
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3303,6 +3303,14 @@ assertNoAdditions {
>      dependencies = [ self.plenary-nvim ];
>    };
>  
> +  screensaver-nvim = super.screensaver-nvim.overrideAttrs (old: {
> +    meta = old.meta // {
> +      description = "Screensaver plugin for Neovim";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ m3l6h ];

Oh, right, sorry. CI does not see vimPlugins as there are no rebuilds (for technical reasons, vim plugins are not built by hydra). Then it's fine
