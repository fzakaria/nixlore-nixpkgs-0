From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: 6.13.3 -> 6.15.2
Date: Sun, 27 Sep 2026 11:56:22 +0000
Message-ID: <556605.c5855605614@nixpkgs.nixlore.dev>
In-Reply-To: <556605@nixpkgs.nixlore.dev>
References: <556605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556605#issuecomment-5855605614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556605-to-release-26.05 origin/release-26.05
cd .worktree/backport-556605-to-release-26.05
git switch --create backport-556605-to-release-26.05
git cherry-pick -x bb3bae30a7647b3b8c3f8613e5acdb80f553d67b
```
