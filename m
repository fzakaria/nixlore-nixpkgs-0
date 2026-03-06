From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Fri, 06 Mar 2026 01:43:31 +0000
Message-ID: <470366.c4008958521@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4008958521
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. We don't need to add entry to nixos/modules/module-list.nix?

Thanks, this is fixed now.

> 2. zram and swap are both in `nixos/modules/config`. I guess putting it there for reference would be better.

ummm, That's a good suggestion. And going one step further, should we rename the option from `boot.zswap.*` to `zswap.*` ?
