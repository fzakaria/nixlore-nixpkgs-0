From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.vicious: 2.6.0 -> 2.7.1, build with luarocks
Date: Sun, 31 May 2026 09:08:07 +0000
Message-ID: <525665.r4396628881@nixpkgs.nixlore.dev>
In-Reply-To: <525665@nixpkgs.nixlore.dev>
References: <525665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525665#pullrequestreview-4396628881
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package now works when I use it with awesome and I can also require it in a standalone lua env (when I patch in awesome or gears.timer).

I am not sure if the linking to lib is needed. Awesome will search both paths and I would consider it "cleaner" if all lua packages follow one pattern and don't have such exceptions.
