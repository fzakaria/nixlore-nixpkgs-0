From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Sun, 27 Sep 2026 08:09:40 +0000
Message-ID: <559645.c5854091067@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#issuecomment-5854091067
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an actual RFC about all that. 

>Should this new meta item be mandatory for every new package?

Not yet, this is a discussion to have when categories are used widely enough and stably enough to see if choosing one is easy.

>Should we backfill existing packages?

Eventually, by people who are interested in categorisation.

>How do we handle contradictions?
>What happens if a maintainer has an opinion about one of the above, but a reviewer disagrees?
>Arguments about package B belonging in categories X, Y, Z, but then another use saying they belong in F, x, Z, but not Y.

According to the RFC, the categorisation team is considered maintainers of categorisation, and does arbitration in case of disagreements. The people trying to do an implementation are also in the process of creating a team.

>Do we create a new category for every special package?

No, and categorisation team resolves doubts.

> I just don't view any of these as productive use of contributor or maintainer time.

RFC mandates that people interested to fill in this information shall be able to add a mechanism for filling in this information.
