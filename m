From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 18 Dec 2025 12:24:55 +0000
Message-ID: <470883.rc2630857058@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628010760@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628010760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2630857058
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

> I don't think that's necessary. It sounds like a bit of a pain to maintain. People who really don't want to migrate can pin a previous version of nixpkgs.

What about old plugins that we have in nixpkgs and can depend on the old nvim-treesitter API?
