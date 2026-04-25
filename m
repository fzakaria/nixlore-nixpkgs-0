From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 25 Apr 2026 00:00:02 +0000
Message-ID: <513224.r4174098887@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#pullrequestreview-4174098887
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not totally persuaded that this is something the merge bot should do: in my head, it effectively gives maintainers commit privileges over their package. When a committer presses "merge when ready" on a PR with failing CI, GitHub enables auto-merge, which will (absent action) never succeed. So the merge bot's current behavior matches the committer experience in this way. :)

If we should do this, though, we should definitely detect blocking reviews by committers, which also prevent auto-merge.
