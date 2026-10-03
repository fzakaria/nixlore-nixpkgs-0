From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: turn lua, lua5, luaPackages into aliases
Date: Sat, 03 Oct 2026 17:04:52 +0000
Message-ID: <569839.c5971400569@nixpkgs.nixlore.dev>
In-Reply-To: <569839@nixpkgs.nixlore.dev>
References: <569839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569839#issuecomment-5971400569
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for the former if they wanted to support a different interpreter they would have done it.

I'm not so sure -- for example a nixpkgs maintainer might have chosen `lua` because the upstream package mentioned that it would work hard to support every Lua version.

For the upstream dependency case, I think its worth having nixpkgs maintainers add a comment to their derivation that acknowledges that the upstream package is using an "out-of-support" version of Lua in a non-security-sensitive manner. Or `meta.problems.unsupportedLua` could also work.
