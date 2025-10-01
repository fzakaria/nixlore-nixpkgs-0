From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Wed, 01 Oct 2025 23:14:02 +0000
Message-ID: <443671.c3358471270@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3358471270
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djd

> It's easier for me to carry this overlay than go back and redo commits because it would fit the GitHub workflow better

Note this is not about any workflow imposed by Github; it is that it makes human review harder when one cannot easily discern refactorings (which can be trivially be provent to be absent of bugs by checking that the nix eval produces the same `.drv`) from actual changes one has to review and test carefully. That turns reviewing a few lines very carefully into having to review hundreds of lines carefully.

> or because I ignored the commit convention.

That's not a blocker at all (anybody can easily fix that), but you just won't get the nice automated ofborg CI (the packages it attempts to build are determined by the text in the commit message, thus the convention).

> I'm not saying I won't go back and redo this PR, but I also don't think I'll get around to taking a closer look anytime soon. Feel free to use this work as you see fit.

A code drop of something that is working is of course already very useful, thank you for that!

But _somebody_ will have to pick the commits apart to merge it (you, one of us, or anybody else).
