From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kavita: 0.8.8.3 -> 0.9.0.2
Date: Sat, 06 Jun 2026 21:30:26 +0000
Message-ID: <515309.c4640412327@nixpkgs.nixlore.dev>
In-Reply-To: <515309@nixpkgs.nixlore.dev>
References: <515309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515309#issuecomment-4640412327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515309-to-release-25.11 origin/release-25.11
cd .worktree/backport-515309-to-release-25.11
git switch --create backport-515309-to-release-25.11
git cherry-pick -x d1b42099abfe45b694226883fc75c10dd3f7dc5d 08dc6a8739ca34918ea72812f94bd4873bd514aa
```
