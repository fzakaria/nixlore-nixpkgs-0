From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astropy: 7.2.0 -> 8.0.0
Date: Tue, 30 Jun 2026 15:34:41 +0000
Message-ID: <536746.c4845277370@nixpkgs.nixlore.dev>
In-Reply-To: <536746@nixpkgs.nixlore.dev>
References: <536746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536746#issuecomment-4845277370
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems like a dependency is failing on staging-next
> 
> Without `--checkout commit` it is trying to rebase this PR on master, while this PR both needs and fixes `staging-next`

Are you sure it rebases the PR on `master`? According to [this part of nixpkgs-review's README](https://github.com/Mic92/nixpkgs-review#checkout-strategy-recommend-for-r-ryantm--cachix):

> By default, nixpkgs-review pr will merge the pull request into the pull request's target branch (most commonly master).
