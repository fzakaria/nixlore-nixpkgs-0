From: "M3L6H" <M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.screensaver-nvim: init at 0-unstable-2026-03-02
Date: Tue, 03 Mar 2026 20:58:39 +0000
Message-ID: <496287.rc2880449298@nixpkgs.nixlore.dev>
In-Reply-To: <496287.rc2880384840@nixpkgs.nixlore.dev>
References: <496287@nixpkgs.nixlore.dev> <496287.rc2880384840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496287#discussion_r2880449298
X-GitHub-Login: M3L6H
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

I wasn't aware that would happen. I have added myself as the maintainer for a couple of the other vimPlugins I added to nixpkgs, but I don't think I've received any pings. Where would I expect to see this? It's not in my email.

In the contributing guidelines, it mentions I should add myself as a maintainer when adding new packages to nixpkgs, which is why I added myself:

> Some notes:
> - Add yourself as the maintainer of the package.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
