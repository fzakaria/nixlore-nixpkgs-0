From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Tue, 22 Jul 2025 22:11:31 +0000
Message-ID: <426828.c3104975273@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3104975273
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i would argue (convergence in) the `settings` name discussion should not have to be in scope for the purpose of this PR

Like @nezia1 said, that's definitely in scope. The reason for splitting off the PR is (a) to discuss the *functionality changes* (restrictions in usage + "splat" ergonomics), as well as (b) introducing better *documentation* for the format. I included an example module with my preference of option naming, and mentioned in the PR why i think we need to diverge from `settings`. I think it's important we get it right.
