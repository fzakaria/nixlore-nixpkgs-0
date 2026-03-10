From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build(deps): bump korthout/backport-action from 4.1.0 to 4.2.0
Date: Tue, 10 Mar 2026 05:53:24 +0000
Message-ID: <498200.c4028883690@nixpkgs.nixlore.dev>
In-Reply-To: <498200@nixpkgs.nixlore.dev>
References: <498200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498200#issuecomment-4028883690
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The new [add_author_as_reviewer](https://github.com/korthout/backport-action?rgh-link-date=2026-03-10T01%3A52%3A36Z#add_author_as_reviewer) input allows backport-action to request a review from the author of the original pull request on the backport pull request.
> 
> Ooh, would we like to enable this?

SGTM, assuming it fails gracefully when the author _cannot_ be added (e.g. not a maintainer)
