From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 15:36:34 +0000
Message-ID: <589544.c6983292954@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#issuecomment-6983292954
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Work done as part of the [Nix@NGI](https://nixos.org/community/teams/ngi) packaging effort for the [Python Calendaring Ecosystem](https://nlnet.nl/project/Python-Webcalendaring) project
> 
> Can you explain why that requires `teams.ngi` to be added to each package?

It's not required, but it does help us keep track of which NGI-related packages exist in Nixpkgs.

It also keeps us notified of changes and breakages regarding them so we could help keeping them up-to-date and fixing them (e.g. through [maintainermode](https://maintainermode.org/search?q=team%3Angi)) instead of suddenly being blocked by breakages, [downstream](https://github.com/ngi-nix/forge), and in which case we'd have to fix them anyways.

This said, I trust that those packages are in good hands with you as a maintainer, so I'm okay with removing this change if it's a deal-breaker for you.
