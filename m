From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord{,-ptb,-canary,-development}: bump linux versions
Date: Sun, 23 Nov 2025 03:17:17 +0000
Message-ID: <463736.c3567426227@nixpkgs.nixlore.dev>
In-Reply-To: <463736@nixpkgs.nixlore.dev>
References: <463736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463736#issuecomment-3567426227
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-463736-to-release-25.05 origin/release-25.05
cd .worktree/backport-463736-to-release-25.05
git switch --create backport-463736-to-release-25.05
git cherry-pick -x f9b8078f4632cc3cb6c22c1240901b1f85ac473e 76744cdccf14ea7bdeb97572c4589babf7055b36 73ba1b7d50cc33b10986383a99acd34b24d2796f 0f453163734dbc1072a1bbcef780685691e6521a
```
