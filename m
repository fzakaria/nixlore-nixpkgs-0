From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: 9.7 -> 9.8
Date: Sun, 07 Sep 2025 21:08:18 +0000
Message-ID: <440887.c3264052444@nixpkgs.nixlore.dev>
In-Reply-To: <440887@nixpkgs.nixlore.dev>
References: <440887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440887#issuecomment-3264052444
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-440887-to-release-25.05 origin/release-25.05
cd .worktree/backport-440887-to-release-25.05
git switch --create backport-440887-to-release-25.05
git cherry-pick -x 81441f923c876229444a2d179bed6820a121ea03
```
