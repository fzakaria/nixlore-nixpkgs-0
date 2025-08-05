From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo-rs: 0.2.7 -> 0.2.8
Date: Tue, 05 Aug 2025 01:21:51 +0000
Message-ID: <430885.c3152953399@nixpkgs.nixlore.dev>
In-Reply-To: <430885@nixpkgs.nixlore.dev>
References: <430885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430885#issuecomment-3152953399
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430885-to-release-25.05 origin/release-25.05
cd .worktree/backport-430885-to-release-25.05
git switch --create backport-430885-to-release-25.05
git cherry-pick -x 8c637141da3eeff32a07b0bb8d707ca83aa70d40
```
