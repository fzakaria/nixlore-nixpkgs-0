From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {_2ship2harkinian,shipwright,lighthouse-bk64,spaghettikart}: simplify fetchFromGithub
Date: Mon, 07 Dec 2026 07:29:13 +0000
Message-ID: <598488.c7475035181@nixpkgs.nixlore.dev>
In-Reply-To: <598488@nixpkgs.nixlore.dev>
References: <598488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598488#issuecomment-7475035181
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-598488-to-release-26.05 origin/release-26.05
cd .worktree/backport-598488-to-release-26.05
git switch --create backport-598488-to-release-26.05
git cherry-pick -x 0e2d2ef7eea7180ab69d584a71d8f705c80c1a33 464ad70f7f968d7f7b1b58759db0775b387f4c0a 32ba5eb986d0c8d4a06c8386d7f5dcbf5c742d0f 06185227ee3947b21aef72e224ac8ec1ac6f48c2
```
