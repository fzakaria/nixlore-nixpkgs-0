From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.9.0 -> 1.9.1
Date: Thu, 08 Jan 2026 03:40:52 +0000
Message-ID: <477861.c3721745562@nixpkgs.nixlore.dev>
In-Reply-To: <477861@nixpkgs.nixlore.dev>
References: <477861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477861#issuecomment-3721745562
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-477861-to-release-25.11 origin/release-25.11
cd .worktree/backport-477861-to-release-25.11
git switch --create backport-477861-to-release-25.11
git cherry-pick -x 238569283b408cf46e3a1d2d5587418dec5a90e9
```
