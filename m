From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-edge: no active committer in meta.maintainers
Date: Mon, 01 Sep 2025 17:33:02 +0000
Message-ID: <439236.c3242985546@nixpkgs.nixlore.dev>
In-Reply-To: <439236@nixpkgs.nixlore.dev>
References: <439236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439236#issuecomment-3242985546
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this rule could cause some problems due to the extremely low number of committers that actually exist. I personally use `microsoft-edge`, I was one of the many users who was affected by its removal in https://github.com/NixOS/nixpkgs/pull/407617 and had moved it in-tree to my own configurations until it was re-introduced in https://github.com/NixOS/nixpkgs/pull/411663. I'm also **not** a committer (yet).

This situation poses a problem for the existence of this package. If there are no committers that actively use the package, they wouldn't be interested in maintaining it. Even if there are non-committers who are willing to take an active maintenance role, they cannot merge PRs due to not being committers.

~~For this particular package, I assume I could use @NixOS/nixpkgs-merge-bot since it exists in `pkgs/by-name`, which can circumvent the requirement to a degree. If that flexibility can be accepted as part of these rules, then I'm okay with it, otherwise I'd be wary of making this a de-facto rule.~~

For this particular package, I could merge @r-ryantm PRs via @NixOS/nixpkgs-merge-bot myself, but I would not be able to do anything for backport PRs or updates that I push manually. This isn't ideal since I don't want this package to constantly be at risk of disappearing due to a lack of interested committers.
