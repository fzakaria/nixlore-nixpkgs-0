From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Sat, 18 Jul 2026 14:25:33 +0000
Message-ID: <539572.c5011611015@nixpkgs.nixlore.dev>
In-Reply-To: <539572@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#issuecomment-5011611015
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The errors you ran into seem to be related to the earlier code I had deleted (the add-opens and add-exports flags).. but on my system that caused some warnings about them being unknown modules and removing them didn't cause problems.
> 
> But I'll include them back again.. I'm a bit confused about this part though, but if this fixes it I will look into it.

Seems to have worked.

> You're right about this being pretty old and broken, and that being a reason to remove it from nixpkgs. But honestly I'm having fun debugging these issues, and learning some interesting quirks along the way. So I would love to maintain it just for my love for nix! But again, no pressure on you either to maintain this package further. If the current fix doesn't work out I could publish it as an NUR package as you suggested 👍

Seems to work now so I'm down for giving it another 2 years until the next breakage, and then we can think about it again.

> As for the AI bit, I've used it mostly to understand and explain a few things better and wherever possible make the code better, but most of the work was manual(including every comment and the PR message, I just tend to make them very long and explanatory as I'm accustomed to it :)). But yeah, I've corrected them now

Yeah, I thought that maybe you did, sorry for suggesting it might be AI, I'm never doing commit messages with more that 5 words so I might just be biased here.

LGTM.
