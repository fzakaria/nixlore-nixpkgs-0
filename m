From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logana: Init at 1.0.1
Date: Sun, 16 Nov 2025 18:12:26 +0000
Message-ID: <462283.c3539081855@nixpkgs.nixlore.dev>
In-Reply-To: <462283@nixpkgs.nixlore.dev>
References: <462283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462283#issuecomment-3539081855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gotta say that a couple friends using it matches pretty much what the policy talks about regarding "if it's a niche of 5 people it's probably too small". There's also no issues/PRs by people other than @emilycares. The fact that @emilycares is willing to maintain her own package in Nixpkgs does help though, because it ties upstream to Nixpkgs maintenance.

Still, considering that every package gets regularly built by Hydra and consumes disk space, I'm leaning towards it not being worth to add to Nixpkgs at the current time. @emilycares I recommend you check out whether https://www.cachix.org/ works for you, notably it provides a free 5GB tier for open-source projects and can easily be integrated into the [flake.nix](https://github.com/emilycares/logana/blob/main/flake.nix) you already have in your project.
