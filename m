From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: fix incorrect license
Date: Thu, 07 May 2026 15:23:59 +0000
Message-ID: <517720.rc3202629985@nixpkgs.nixlore.dev>
In-Reply-To: <517720.patch.b9cf1dea501a@nixpkgs.nixlore.dev>
References: <517720@nixpkgs.nixlore.dev> <517720.patch.b9cf1dea501a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517720#discussion_r3202629985
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3902,7 +3902,13 @@ assertNoAdditions {
>        # Issue: https://github.com/NixOS/nixpkgs/issues/394939
>        self.plenary-nvim
>      ];
> -  };
> +
> +    meta = old.meta // {
> +      # License not found by vim-plugins-updater
> +      # Context: https://github.com/nix-community/nixvim/issues/4281#issuecomment-4395432583

Not relevant for the codebase
