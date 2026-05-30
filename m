From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.reactive-nvim: init at unstable-2026-05-30
Date: Sat, 30 May 2026 18:41:03 +0000
Message-ID: <526045.c4583815854@nixpkgs.nixlore.dev>
In-Reply-To: <526045@nixpkgs.nixlore.dev>
References: <526045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526045#issuecomment-4583815854
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a simple plugin that should be added to the `generated.nix`, please consult https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs or just run
> 
> ```shell
> git reset --hard HEAD~1
> nix-build -A vimPluginsUpdater
> ./result/bin/vim-plugins-updater add 'https://github.com/rasulomaroff/reactive.nvim'
> ```

oh i didn't know that, well good to know alr, i am on it then
