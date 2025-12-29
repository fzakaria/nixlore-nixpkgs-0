From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jj-nvim: init at 2025-12-25
Date: Mon, 29 Dec 2025 15:00:52 +0000
Message-ID: <475014.r3616083015@nixpkgs.nixlore.dev>
In-Reply-To: <475014@nixpkgs.nixlore.dev>
References: <475014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475014#pullrequestreview-3616083015
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use the update script from master; you are running an extremely old version of nixpkgs.

```sh
git reset --hard HEAD~1
nix-build -A vimPluginsUpdater
./result/bin/vim-plugins-updater add 'https://github.com/NicolasGB/jj.nvim'
git push -f
```
