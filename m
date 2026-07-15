From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Wed, 15 Jul 2026 09:07:55 +0000
Message-ID: <539572.c4978851843@nixpkgs.nixlore.dev>
In-Reply-To: <539572@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#issuecomment-4978851843
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've included the suggested changes now (commit messages, comments, etc.).

The errors you ran into seem to be related to the earlier code I had deleted (the add-opens and add-exports flags).. but on my system that caused some warnings about them being unknown modules and removing them didn't cause problems.

But I'll include them back again.. I'm a bit confused about this part though, but if this fixes it I will look into it.

You're right about this being pretty old and broken, and that being a reason to remove it from nixpkgs. But honestly I'm having fun debugging these issues, and learning some interesting quirks along the way. So I would love to maintain it just for my love for nix! But again, no pressure on you either to maintain this package further. If the current fix doesn't work out I could publish it as an NUR package as you suggested :+1: 

As for the AI bit, I've used it mostly to understand and explain a few things better and wherever possible make the code better, but most of the work was manual(including every comment and the PR message, I just tend to make them very long and explanatory as I'm accustomed to it :)). But yeah, I've corrected them now

Thanks for taking the time to review the changes very quickly!
