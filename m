From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] assorted UI applications: add man output
Date: Mon, 12 Jan 2026 10:47:41 +0000
Message-ID: <459890.c3737927421@nixpkgs.nixlore.dev>
In-Reply-To: <459890@nixpkgs.nixlore.dev>
References: <459890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459890#issuecomment-3737927421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come I wasn't pinged by CI for the GnuRadio changes here? Could it be because one of the `prepare` steps in CI failed? This is annoying and @basbebe is completely accurate. @SuperSandro2000 the fact that you haven't created a PR right away reverting the changes to Gnuradio, is very worrying. Also, even if the PR changes are justified, they should have been split to separate PRs per package. The minimum was to at least split the changes that need to go through `staging` and those that don't.

BTW, what does `assorted UI applications` mean? Such an obscure PR title, mixing changes to seemingly unrelated packages, should definitely get a review - this is not a trivial package version bump PR.
