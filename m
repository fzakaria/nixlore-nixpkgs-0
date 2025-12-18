From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 18 Dec 2025 14:15:13 +0000
Message-ID: <470883.rc2631268685@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628010760@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628010760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2631268685
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

> What about old plugins that we have in nixpkgs and can depend on the old nvim-treesitter API?

We should remove `nvim-treesitter-refactor` while migrating to main. It will not build with the new main branch because of API difference. I haven't checked the others.
