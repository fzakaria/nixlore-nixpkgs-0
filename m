From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par2cmdline: 1.3.0 -> 1.4.0
Date: Fri, 11 Sep 2026 01:01:01 +0000
Message-ID: <561617.c5627763278@nixpkgs.nixlore.dev>
In-Reply-To: <561617@nixpkgs.nixlore.dev>
References: <561617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561617#issuecomment-5627763278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-561617-to-release-26.05 origin/release-26.05
cd .worktree/backport-561617-to-release-26.05
git switch --create backport-561617-to-release-26.05
git cherry-pick -x 7173277b57e2b75f042a2d6e5a4e57284264be5b
```
