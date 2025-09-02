From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 18:04:20 +0000
Message-ID: <439255.c3246311577@nixpkgs.nixlore.dev>
In-Reply-To: <439255@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#issuecomment-3246311577
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, if you want GitHub to display the diff of stacked PRs more sensibly, you can push the first PR to a branch in the Nixpkgs repository, and then open a second PR that targets that PR’s branch. This will show only the additional commits compared to the first PR, and when the first PR is merged, the second PR will automatically adjust to target the first PR’s base branch instead. GitHub doesn’t have great support for this workflow, and it’s unfortunate that it requires the preemptive use of branches on the main repo, but it’s a better review experience than the commits being included in both PRs.

Yeah, I'm aware of that. I kinda dislike pushing my own branches to the nixpkgs repo, though... because I spent quite some time cleaning up accidentally pushed and then abandoned branches there. There are still plenty. For me, `wip-` branches / the nixpkgs repo is for when I want to collaborate with others, which is not the case here.

I think reviewing commit-by-commit is not that bad, if you know where to start.
