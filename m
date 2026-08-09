From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 01:35:33 +0000
Message-ID: <550592.c5229202577@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#issuecomment-5229202577
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not the biggest fan of the manual app bundle assembly, but I'm also not sure how realistic that is to abstract away, as I don't know enough Darwin.

I added a hook which simplifies it a bit, lemme know what you think
I have yet to properly test it with another package though, compiling all of this takes hours 😩 
So it might need some fixes still
