From: "andy5995" <andy5995@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dealers-choice: init at 0.0.15
Date: Tue, 12 May 2026 19:02:02 +0000
Message-ID: <509887.c4433796573@nixpkgs.nixlore.dev>
In-Reply-To: <509887@nixpkgs.nixlore.dev>
References: <509887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509887#issuecomment-4433796573
X-GitHub-Login: andy5995
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Welcome to Nixpkgs! Your code looks good for the most part; I've left you just a few easy comments.

Thank you!

> 
> However, I am a bit concerned that the package might be too young right now to meet the requirements for inclusion listed in [pkgs/README.md](https://github.com/NixOS/nixpkgs/tree/master/pkgs/README.md) -- specifically that the package should be mature, likely to be long-lasting, and have a reasonably wide userbase. I'm not sure that can be confidently said right now.

I typically have a history of maintaining my "pet" projects and fixing bugs in a timely manner. I thought I'd submit it to NixOS, as they already include two other packages of which I'm the upstream maintainer (rmw and canfigger). Dealer's Choice is in a few other repositories, and to the best of my knowledge, there haven't been any distro bug reports filed on it  yet. I play this game with my family and friends online, so I try to keep it as stable and bug-free as possible (and have a pretty decent CI set up). Typically we play for an hour and don't run into any serious issues. But as you noted, it's not mature (almost a year old, with 13 alpha releases); if that's a primary concern, then this project will have to be rejected. I'd be happy to submit to the NUR if that's the case. Perhaps an option in addition to yours would be to leave this PR open for a bit and hope that a few people might try the game and give some additional feedback. :)
