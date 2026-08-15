From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kas: 5.3 -> 5.4
Date: Sat, 15 Aug 2026 15:12:30 +0000
Message-ID: <536139.c5302847524@nixpkgs.nixlore.dev>
In-Reply-To: <536139@nixpkgs.nixlore.dev>
References: <536139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536139#issuecomment-5302847524
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536139-to-release-26.05 origin/release-26.05
cd .worktree/backport-536139-to-release-26.05
git switch --create backport-536139-to-release-26.05
git cherry-pick -x ded00ca14faa8dcf6e05eec2c700f60eec002c05
```
