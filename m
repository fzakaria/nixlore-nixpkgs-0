From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coop-nvim: init at 0-unstable-2026-04-20
Date: Mon, 08 Jun 2026 06:57:43 +0000
Message-ID: <529266.c4646180577@nixpkgs.nixlore.dev>
In-Reply-To: <529266@nixpkgs.nixlore.dev>
References: <529266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529266#issuecomment-4646180577
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to revert this. I'd suggest to do the revert and addition of the Lua package in a separate PR:

There is some documentation: 

https://github.com/NixOS/nixpkgs/blob/3a859ae533dc6da36489fdfbf032d6c0bf48a822/doc/languages-frameworks/lua.section.md?plain=1#L156-L163

(We should probably link to it in the neovim section...)

Afaik, the lua packages updater can't be used to add a single package (is this still the case @teto @khaneliman?)
So if I want to add a single plugin, I either do it manually or run the updater, yank the lines it generated for the new package, reset and then add the yanked lines back.
