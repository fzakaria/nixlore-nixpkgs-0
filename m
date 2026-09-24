From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Thu, 24 Sep 2026 12:20:20 +0000
Message-ID: <541813.c5813955892@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5813955892
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-541813-to-release-26.05 origin/release-26.05
cd .worktree/backport-541813-to-release-26.05
git switch --create backport-541813-to-release-26.05
git cherry-pick -x c1ce6ad8bef717c49b33ba8ada5310c8df07090e 511eba40381db8cd59e9b180110fb006522808fe 87900bbdf205245a44ab70371a09c845c49385de 07acb491aa2da841d1cad719772ddb18b84bf222
```
