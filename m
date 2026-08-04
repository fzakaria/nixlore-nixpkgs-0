From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: 1.4.8 -> 1.4.9
Date: Tue, 04 Aug 2026 09:16:52 +0000
Message-ID: <539050.c5176997536@nixpkgs.nixlore.dev>
In-Reply-To: <539050@nixpkgs.nixlore.dev>
References: <539050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539050#issuecomment-5176997536
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539050-to-release-26.05 origin/release-26.05
cd .worktree/backport-539050-to-release-26.05
git switch --create backport-539050-to-release-26.05
git cherry-pick -x 50348232a9f64846c25f07d0427834ff8060c641
```
