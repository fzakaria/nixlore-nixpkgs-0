From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] build(deps): bump actions/upload-artifact from 5.0.0 to 6.0.0
Date: Tue, 16 Dec 2025 17:51:38 +0000
Message-ID: <471121.c3661728890@nixpkgs.nixlore.dev>
In-Reply-To: <471121@nixpkgs.nixlore.dev>
References: <471121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471121#issuecomment-3661728890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471121-to-release-25.11 origin/release-25.11
cd .worktree/backport-471121-to-release-25.11
git switch --create backport-471121-to-release-25.11
git cherry-pick -x 7d79444cbcac6c1d67ba7ac9d338a17c9f09e58a
```
