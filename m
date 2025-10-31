From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: 0.8.0 -> teamtype: 0.9.0; update editor plugins
Date: Fri, 31 Oct 2025 16:04:35 +0000
Message-ID: <456770.rc2481943070@nixpkgs.nixlore.dev>
In-Reply-To: <456770.patch.c9a798a92686@nixpkgs.nixlore.dev>
References: <456770@nixpkgs.nixlore.dev> <456770.patch.c9a798a92686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456770#discussion_r2481943070
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -73,6 +73,7 @@ mapAliases (
>      easymotion = vim-easymotion;
>      echodoc = echodoc-vim;
>      eighties = vim-eighties;
> +    ethersync = throw "'ethersync' was renamed to 'teamtype'."; # Added 2025-10-31

If it's just a rename, you don't need to throw. Just use the new name as the value.
