From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] heroic{,-unwrapped}: 2.22.0 -> 2.22.1; gogdl: 1.2.1 -> 1.3.0
Date: Sun, 30 Aug 2026 03:24:07 +0000
Message-ID: <557030.c5466455183@nixpkgs.nixlore.dev>
In-Reply-To: <557030@nixpkgs.nixlore.dev>
References: <557030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557030#issuecomment-5466455183
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future, on this kind of thing (where part of a commit is backported and part of it is not), please keep the `cherry picked from...` trailer instead of using `Not-cherry-picked-because`. That shows a diff of the diffs involved, which makes it easier to double-check things. (`Not-cherry-picked-because` is good for stable-branch commits that don't have a corresponding unstable-branch commit at all.)
