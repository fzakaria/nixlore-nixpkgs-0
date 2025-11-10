From: "hajoha" <hajoha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpencloudOIDCwebfingerproxy: init at 1.0.0
Date: Mon, 10 Nov 2025 16:41:09 +0000
Message-ID: <459819.c3512757514@nixpkgs.nixlore.dev>
In-Reply-To: <459819@nixpkgs.nixlore.dev>
References: <459819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459819#issuecomment-3512757514
X-GitHub-Login: hajoha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Nixpkgs' title conventions apply to both commits and PRs. You got the commits right, just rename the PR accordingly
> 
>     2. Regroup your edits into 3 commits: new maintainer -> new package -> new module. Minor edits aren't worth a commit, let alone 4 of them. May `git rebase -i` and `git push --force-with-lease` be with you

thank you very much



> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.
> > https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
> 
> Initiated 4 days ago, 6 commits by a single person, zero contributions from outside. Is this really a mature piece of software?


Please see the following link: https://github.com/opencloud-eu/desktop/issues/246. To run ZITADEL and OpenCloud with all their features, this Go program is required. Ideally, it would be possible to configure everything via Nix. However, please feel free to close the PR if you think it is unsuitable.
