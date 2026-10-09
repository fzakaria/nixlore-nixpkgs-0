From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Fri, 09 Oct 2026 10:11:21 +0000
Message-ID: <572037.c6078836677@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#issuecomment-6078836677
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tic-80` was affected, but it doesn't seem like the package even uses the nixpkgs version of fennel. It vendors an old `fennel.lua` and a `fennel.h` it creates with `xxd`, regardless of `PREFER_SYSTEM_LIBRARIES`; the update instructions for that are manual. I think it shouldn't make any difference to just remove the fennel dependency from tic-80. Does this check out @blinry?

You're right, that dependency seems unused. TIC-80 uses a `PREFER_SYSTEM_LIBRARIES` flag for *some* of its dependencies, but apparently not for Fennel.

Thanks for checking in! :)
