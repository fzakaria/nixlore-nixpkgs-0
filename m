From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: add updater tests
Date: Fri, 22 May 2026 15:06:59 +0000
Message-ID: <521998.c4519878935@nixpkgs.nixlore.dev>
In-Reply-To: <521998@nixpkgs.nixlore.dev>
References: <521998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521998#issuecomment-4519878935
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wont comment on the code itself since I trust you to do the right thing. I just want to comment about the strategy: adding a testsuite is great and all but I wonder if this passes the threshold that the updater should live outside nixpkgs.
> 
> Answering this question might help alleviate the frustration with @PerchunPak's rewrite at #380691 . I had a quick look at the time at the PR and it was just way too many changes without previous concertation.
> 
> I am ok wether you decide to keep it inside or move it outside nixpkgs (to nix-community idealyl?) providing we agree on some design guidelines. Care is needed since this would impact the luarocks and/or kakoune updaters that rely on it as well.

Honestly, that was one of my thoughts too... it felt dirty and like maybe it does make sense to pull out into `nix-community` if we want to make it more maintainable. I just know everyone's hesitation was a random repo under a single person's control without review of changes being made all at once with real regressions at the time.
