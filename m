From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Sat, 25 Apr 2026 00:20:22 +0000
Message-ID: <513224.c4317179346@nixpkgs.nixlore.dev>
In-Reply-To: <513224@nixpkgs.nixlore.dev>
References: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224#issuecomment-4317179346
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not totally persuaded that this is something the merge bot should do: in my head, it effectively gives maintainers commit privileges over their package. When a committer presses "merge when ready" on a PR with failing CI, GitHub enables auto-merge, which will (absent action) never succeed. So the merge bot's current behavior matches the committer experience in this way. :)

In my head enabling auto-merge that does nothing is not a great experience. Its cheap to make it better than github default
