From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: turn lua, lua5, luaPackages into aliases
Date: Sat, 03 Oct 2026 16:37:45 +0000
Message-ID: <569839.c5971158138@nixpkgs.nixlore.dev>
In-Reply-To: <569839@nixpkgs.nixlore.dev>
References: <569839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569839#issuecomment-5971158138
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages target their interpreter of interest (5.1 forneovim, the interpreter of love2d for a game).

Yes, though this PR does just choose that interpreter of interest for ~100 packages. Some applications actually support ranges of interpreters so it may be good to give maintainers notice.
