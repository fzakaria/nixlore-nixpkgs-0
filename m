From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: turn lua, lua5, luaPackages into aliases
Date: Sat, 03 Oct 2026 18:10:18 +0000
Message-ID: <569839.c5972019188@nixpkgs.nixlore.dev>
In-Reply-To: <569839@nixpkgs.nixlore.dev>
References: <569839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569839#issuecomment-5972019188
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looking at https://github.com/NixOS/nixpkgs/pull/540720 more, I don’t think that’s super relevant to these changes. That meta attribute is for Lua packages (ex. `luaPackages.busted`), while this PR and the linked issue is about non-Lua packages that depend on Lua (ex. `pkgs.neovim`)
