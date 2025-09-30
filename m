From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update AppArmor policies
Date: Tue, 30 Sep 2025 22:47:26 +0000
Message-ID: <443245.c3354031803@nixpkgs.nixlore.dev>
In-Reply-To: <443245@nixpkgs.nixlore.dev>
References: <443245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443245#issuecomment-3354031803
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tnias I was personally debating this exact change so I would be okay with adding it. My worry is that it makes having multiple apparmor rules for the same binary more difficult (ex. running two miniflux instances, one from nixpkgs stable, one from nixpkgs unstable).

Maybe we can add the nix hash to the profile name suffix as a compromise, but that may work better as a future PR.
