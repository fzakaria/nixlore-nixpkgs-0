From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Wed, 18 Feb 2026 16:49:29 +0000
Message-ID: <435641.c3921923701@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-3921923701
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the notion that moving to 2.5 is a big change and may introduce breakage in some situations. 
Personally, I also find the direction of the gnupg project concerning given that further fragmentation is not going to increase the userbase of PGP encryption.

However 2.4.9 is reaching EOL in a couple of months, so we have to sort this out in some way for the 26.05 release.
The fact that upstream has slowly switched the 2.5 branch from dev. to the official branch is also concerning in my opinion.
Therefore, I would not solely rely on a possible 2.6 being released before 26.05. Maybe an option would be to add a new `gnupg_25` package to initialize a sort of transition period, while we coordinate with other distros.
