From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter-legacy: don't warn on allowAliases == false
Date: Fri, 17 Apr 2026 14:42:02 +0000
Message-ID: <510907.rc3101127037@nixpkgs.nixlore.dev>
In-Reply-To: <510907.patch.223b891d8769@nixpkgs.nixlore.dev>
References: <510907@nixpkgs.nixlore.dev> <510907.patch.223b891d8769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510907#discussion_r3101127037
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix

> Can we just move it to `vim/plugins/aliases` with our other deprecations? We have a lot of other aliases/warnings etc that don't fail release check from there.

Doesn't evaluate

```
       error: Alias nvim-treesitter-legacy is still in vim-plugins
```
