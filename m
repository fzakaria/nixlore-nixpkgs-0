From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Wed, 07 Oct 2026 18:34:44 +0000
Message-ID: <571454.c6044343804@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#issuecomment-6044343804
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, why don't we just keep the "lua" dependency? It will be updated when someone makes it point to a more recent lua, and we'll be happy right?

Now, we have an additional burden each time we upgrade these packages (do we need to bump lua as well? And we need not to forget).

From the linked issue:

> In https://github.com/NixOS/nixpkgs/pull/569839, I'm converting every dependency on lua, lua5, or luaPackages into the explicit lua5_2_compat or lua52Packages, to allow for pkgs.lua to be updated to a newer version of the programming language without introducing any backwards incompatibilities.

well I'm not familiar with the lua ecosystem, but I kinda expect people to depend on lua when they don't really care about the version. Like depending on rust for instance, or libX. There would be breakage of course, sometimes. Do you expect that the amount of breakage will be big?
