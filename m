From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi: 10.2.105 -> 10.4.57
Date: Sat, 27 Jun 2026 22:27:27 +0000
Message-ID: <517533.c4822402693@nixpkgs.nixlore.dev>
In-Reply-To: <517533@nixpkgs.nixlore.dev>
References: <517533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517533#issuecomment-4822402693
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our test passes (`NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.unifi --impure`), but UniFi's forums [mention some breakages](https://community.ui.com/search/results/questions?search=10.4.57) (see e.g. [this post](https://community.ui.com/questions/Unifi-network-app-10-4-57-is-buggy/0d69d08b-309f-469f-ad28-a2d4caf6eaf6?reply=2)).
> 
> Let's wait with this version, I'm setting a reminder to take another look next week; if someone needs it faster, leave a comment here.

Think I found one.
https://github.com/NixOS/nixpkgs/issues/536042
