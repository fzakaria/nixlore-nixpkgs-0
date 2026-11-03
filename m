From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.5.4 -> 1.5.5
Date: Tue, 03 Nov 2026 23:13:19 +0000
Message-ID: <582822.c6617884200@nixpkgs.nixlore.dev>
In-Reply-To: <582822@nixpkgs.nixlore.dev>
References: <582822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582822#issuecomment-6617884200
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582822-to-release-26.05 origin/release-26.05
cd .worktree/backport-582822-to-release-26.05
git switch --create backport-582822-to-release-26.05
git cherry-pick -x 6a5ae20f713f73c133979e359a1e7d105e9a931a
```
