From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Thu, 03 Sep 2026 11:55:37 +0000
Message-ID: <554366.c5525336673@nixpkgs.nixlore.dev>
In-Reply-To: <554366@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#issuecomment-5525336673
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i feel like i'm kinda shifting position on PRs like this.
i realize i've personally tried to push modular services forward, while having tried to get more eyes on it as well.

that being said, i think there is a potential conflict of interest between those developing the modular services framework vs those using it, in terms of potential breaking changes and the size of maintainable surface.

i guess there have been those arguing to get this feature tested more widely, but i've been making the argument that modular services overall is more of an experimental refactoring exercise than something adding new features - despite its multiple-instancing of services, which i presume wasn't so much the point in the addition of this _particular_ service (i know i've been able to service multiple `git-pages` websites just using the NixOS module).

i wouldn't so much claim to represents nixpkgs policy in these mixed feelings (tho i think before stepping down nixpkgs core team had at least one member vocally critical toward modular services more generally), but yeah, just sharing considerations, i guess.
