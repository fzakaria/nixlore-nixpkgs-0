From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Mon, 15 Dec 2025 22:54:14 +0000
Message-ID: <471061.r3580495353@nixpkgs.nixlore.dev>
In-Reply-To: <471061@nixpkgs.nixlore.dev>
References: <471061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471061#pullrequestreview-3580495353
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Perfect, thanks.

Yeah, the point of the bot's review is to:

1. Lint any issues with cherry-picks, i.e. missing the commit hash reference.
2. Highlight any difference with the commit being cherry-picked, to aid manual review.
3. Highlight any commits that _aren't_ cherry-picked, so that they aren't glossed over in review.

This means reviewers can have confidence in commits the bot doesn't highlight, because they are clean cherry-picks of something already merged into master.

The things the bot does highlight aren't necessarily problems; they're just things that need manual review.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
