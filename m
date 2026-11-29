From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add dependencies required for Remote Play Together to work
Date: Sun, 29 Nov 2026 15:32:30 +0000
Message-ID: <595075.c7258170758@nixpkgs.nixlore.dev>
In-Reply-To: <595075@nixpkgs.nixlore.dev>
References: <595075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595075#issuecomment-7258170758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-595075-to-release-26.11 origin/release-26.11
cd .worktree/backport-595075-to-release-26.11
git switch --create backport-595075-to-release-26.11
git cherry-pick -x 25ecf64b4b71873c00c80f0c4fc3362f6e8bbba0
```
