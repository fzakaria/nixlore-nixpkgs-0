From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.1-alpha.29 -> 0.0.1-alpha.31
Date: Thu, 04 Dec 2025 21:41:36 +0000
Message-ID: <467553.c3614437903@nixpkgs.nixlore.dev>
In-Reply-To: <467553@nixpkgs.nixlore.dev>
References: <467553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467553#issuecomment-3614437903
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467553-to-release-25.11 origin/release-25.11
cd .worktree/backport-467553-to-release-25.11
git switch --create backport-467553-to-release-25.11
git cherry-pick -x 239ccbbc0902d8ecafca7a01b660c2709416ab38
```
