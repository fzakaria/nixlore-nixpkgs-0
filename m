From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-unity: init at 22aa4a9
Date: Thu, 28 Aug 2025 08:37:52 +0000
Message-ID: <437767.r3163843125@nixpkgs.nixlore.dev>
In-Reply-To: <437767@nixpkgs.nixlore.dev>
References: <437767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437767#pullrequestreview-3163843125
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You've added the plugin to `generated.nix`, but not `vim-plugin-names`. Please do everything through the `vimPluginsUpdater` script

https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs
