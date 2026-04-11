From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: use writeText instead of passAsFile
Date: Sat, 11 Apr 2026 21:40:16 +0000
Message-ID: <498267.r4094261919@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267#pullrequestreview-4094261919
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I got the test failure sorted out in the interim. A PR for that was merged this week, so I just now cherry-picked all 3 commits here onto a fresh branch off master and confirmed all of the tests run clean.

That's about all I need, but if you also want a committer to weigh in I'll likely defer to their thoughts on the more systemic bits of this.

Reviewed-by: abathur <abathur@users.noreply.github.com>
