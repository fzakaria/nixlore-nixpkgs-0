From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 20:41:23 +0000
Message-ID: <425831.c3085409480@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3085409480
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [the GitHub Action] will show up in the edit history of every PR, right? I would sort of like to avoid that.

Correct. However I don't see this as a significant issue. The edit history is fairly tucked away unless you go looking for it.

> I’m not sure why we need to ensure that gets added but not the rest of the checklist.

I don't see the footer as related to the checklist at all. The footer is there for users viewing the PR, while the checklist is intended to be filled out by the PR author (and/or modified to suit the PR).

The goal of this PR is to shorten the template and make it easier to fill out. Removing the footer from the template helps achieve that goal.

Adding it back via GHA is _intended_ to maintain the status quo, while also adding additional consistency for PRs that aren't using the template.

> I prefer just removing the footer entirely but if it’s controversial then I’d rather leave it in than move part of the template to CI.

IMO discussing whether or not we need the footer at all should be done in its own PR.

> There is still of course work to be done afterwards. I don’t think https://github.com/NixOS/nixpkgs/pull/425516 should necessarily be closed

👍
