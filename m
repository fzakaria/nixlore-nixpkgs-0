From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix-diff: 1.1.1 -> 1.2.0
Date: Sat, 24 Jan 2026 14:03:06 +0000
Message-ID: <483362.c3794700571@nixpkgs.nixlore.dev>
In-Reply-To: <483362@nixpkgs.nixlore.dev>
References: <483362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483362#issuecomment-3794700571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483362-to-release-25.11 origin/release-25.11
cd .worktree/backport-483362-to-release-25.11
git switch --create backport-483362-to-release-25.11
git cherry-pick -x 8a6c3a34fcd8193c3c9aa36a0e1577e5540063c0
```
