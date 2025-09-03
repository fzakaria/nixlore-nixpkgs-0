From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpeek: 0.2.3.1 -> 0.2.4
Date: Wed, 03 Sep 2025 19:25:26 +0000
Message-ID: <439159.c3250494826@nixpkgs.nixlore.dev>
In-Reply-To: <439159@nixpkgs.nixlore.dev>
References: <439159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439159#issuecomment-3250494826
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439159-to-release-25.05 origin/release-25.05
cd .worktree/backport-439159-to-release-25.05
git switch --create backport-439159-to-release-25.05
git cherry-pick -x 0bf644ad2ff94aabdd04d0d565fbfe3b346d037f
```
