From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.black-metal-theme-neovim: init at 2.0
Date: Tue, 26 May 2026 10:59:51 +0000
Message-ID: <524398.c4543698686@nixpkgs.nixlore.dev>
In-Reply-To: <524398@nixpkgs.nixlore.dev>
References: <524398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524398#issuecomment-4543698686
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> Link to currently reviewing PR:
> https://github.com/NixOS/nixpkgs/pull/524398
> --------- Report for 'x86_64-linux' ---------
> 1 package built:
> vimPlugins.black-metal-theme-neovim
> 
> Logs can be found under:
> /home/santosh/.cache/nixpkgs-review/pr-524398-5/logs
> 
> error: build log of '/nix/store/4qpanz9fr0lrdgayvx843xxm2xhxqyc4-vimplugin-black-metal-theme-neovim-2.0.drv^*' is not available
> $ /nix/store/23zk8sgzamrbmj1fday15szf7f2279s8-nix-2.34.7/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/santosh/.cache/nixpkgs-review/pr-524398-5/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-41663-409668726/tmpa2zyjhhr.nix --argstr attrs-path /home/santosh/.cache/nixpkgs-review/pr-524398-5/attrs.nix --nix-path 'nixpkgs=/home/santosh/.cache/nixpkgs-review/pr-524398-5/nixpkgs nixpkgs-overlays=/tmp/nix-shell-41663-409668726/tmpgwu78w18' /nix/store/i4jp9xx4xdfi3hvg18lab14jf4z8ssh2-nixpkgs-review-3.8.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
> ```
> 
> I got such error message and the there where no logs in `/home/santosh/.cache/nixpkgs-review/pr-524398-5/logs`
> 
> Though the plugins worked on my machine while using overlay in my config

Yeah that sometimes happens with nixpkgs-review, you can ignore it. The main part is `1 package built:`, if it is green - everything is good
