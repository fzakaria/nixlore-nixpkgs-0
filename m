From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2026-10-06 -> 0-unstable-2026-10-14
Date: Sat, 31 Oct 2026 14:13:15 +0000
Message-ID: <573198.c6544514363@nixpkgs.nixlore.dev>
In-Reply-To: <573198@nixpkgs.nixlore.dev>
References: <573198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573198#issuecomment-6544514363
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573198-to-release-26.05 origin/release-26.05
cd .worktree/backport-573198-to-release-26.05
git switch --create backport-573198-to-release-26.05
git cherry-pick -x e42e09483fdc1e213a994dea8c940b5b817392bb
```
