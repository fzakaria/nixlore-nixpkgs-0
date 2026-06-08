From: "rkochar" <rkochar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coop-nvim: init at 0-unstable-2026-04-20
Date: Mon, 08 Jun 2026 06:47:53 +0000
Message-ID: <529266.c4646117363@nixpkgs.nixlore.dev>
In-Reply-To: <529266@nixpkgs.nixlore.dev>
References: <529266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529266#issuecomment-4646117363
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> issue: this is a library (meant to be used by other plugins as a dependency) that [exists on luarocks](https://luarocks.org/modules/gregorias/coop.nvim). It should be packaged via the `luaPackages`.
> 
> https://github.com/NixOS/nixpkgs/blob/7b858fd0651ce367a4d4aa49836451d1698607aa/doc/languages-frameworks/neovim.section.md?plain=1#L137-L152
> 
> Because it's a library and not a plugin, it doesn't really need to be added to `vimPlugins`.
> 

Should this PR be reverted and a new PR made for adding to luaPackages? Do you know if there are docs to add a package to luaPackage?
