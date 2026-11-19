From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joshuto: fix build
Date: Thu, 19 Nov 2026 08:11:47 +0000
Message-ID: <585976.r5971373312@nixpkgs.nixlore.dev>
In-Reply-To: <585976@nixpkgs.nixlore.dev>
References: <585976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585976#pullrequestreview-5971373312
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be honest, i don't particularly like this. Two reasons:
1. `dontCargoUseSystemLibs` can be forgotten easily, e.g. if the next update happens by bot
2. i'd personally prefer bumping to an `-unstable` version instead of pinning old outdated system dependencies here. But that is on the package maintainers to decide, i don't use this package and so i don't *really* care too much.
