From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.8.1 -> 26.8.2
Date: Thu, 10 Sep 2026 08:55:25 +0000
Message-ID: <561646.c5615914965@nixpkgs.nixlore.dev>
In-Reply-To: <561646@nixpkgs.nixlore.dev>
References: <561646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561646#issuecomment-5615914965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-561646-to-release-26.05 origin/release-26.05
cd .worktree/backport-561646-to-release-26.05
git switch --create backport-561646-to-release-26.05
git cherry-pick -x 511307eb8dfba86da4d1a7ddd1847551a9972ab4
```
