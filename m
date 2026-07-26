From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Sun, 26 Jul 2026 21:04:53 +0000
Message-ID: <537162.c5085392485@nixpkgs.nixlore.dev>
In-Reply-To: <537162@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#issuecomment-5085392485
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, lacking any response form existing lix maintainers here, having received a screenshot of what probably was zulip packaging room, the author being one of the developers of this feature upstream and another upstream lix maintaienr approving already, i'll just go ahead and merge this. It has been long enough to voice disagreements with this PR publicly imo, which has not happened. Any future work may need `mkRemovedOptionModule` or `mkRenamedOptionModule`. As it stands, this addition seems more valuable than waiting for public feedback that may never arrive, and i am willing to take the potential cost of fixups down the line once necessary.
