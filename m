From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 26.09.3 -> 26.09.4
Date: Wed, 18 Nov 2026 13:59:14 +0000
Message-ID: <583606.c6980739199@nixpkgs.nixlore.dev>
In-Reply-To: <583606@nixpkgs.nixlore.dev>
References: <583606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583606#issuecomment-6980739199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583606-to-release-26.05 origin/release-26.05
cd .worktree/backport-583606-to-release-26.05
git switch --create backport-583606-to-release-26.05
git cherry-pick -x 98dad606a7668f9a7bdc08aecb7dd19241ecb954
```
