From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvibrant: 1.1.0 -> 1.2.0-unstable-595.58.03
Date: Sat, 30 May 2026 12:55:55 +0000
Message-ID: <498407.c4582883855@nixpkgs.nixlore.dev>
In-Reply-To: <498407@nixpkgs.nixlore.dev>
References: <498407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498407#issuecomment-4582883855
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498407-to-release-25.11 origin/release-25.11
cd .worktree/backport-498407-to-release-25.11
git switch --create backport-498407-to-release-25.11
git cherry-pick -x 43ec7b801e04f26020f1cbc00db8db7e7b7380c7
```
