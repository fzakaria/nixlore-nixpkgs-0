From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: don't warn on allowAliases == false
Date: Fri, 17 Apr 2026 15:27:10 +0000
Message-ID: <510907.rc3101429894@nixpkgs.nixlore.dev>
In-Reply-To: <510907.rc3101127037@nixpkgs.nixlore.dev>
References: <510907@nixpkgs.nixlore.dev> <510907.rc3101127037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510907#discussion_r3101429894
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix

As [I said](https://github.com/NixOS/nixpkgs/pull/510907#discussion_r3101139669), this is not an alias, it is a package. I check for `allowAliases` because that is the only way to know if we run inside CI/hydra/other "non-interactive" environment
