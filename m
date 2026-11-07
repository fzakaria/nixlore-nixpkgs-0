From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: re-add
Date: Sat, 07 Nov 2026 15:36:59 +0000
Message-ID: <584534.c6709123054@nixpkgs.nixlore.dev>
In-Reply-To: <584534@nixpkgs.nixlore.dev>
References: <584534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584534#issuecomment-6709123054
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584534-to-release-26.05 origin/release-26.05
cd .worktree/backport-584534-to-release-26.05
git switch --create backport-584534-to-release-26.05
git cherry-pick -x f9b44bb14af83919dd3e79a01a97330d550ab0c3
```
