From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-dashboards: init at 3.8.0
Date: Sat, 19 Sep 2026 17:39:23 +0000
Message-ID: <496303.c5743997607@nixpkgs.nixlore.dev>
In-Reply-To: <496303@nixpkgs.nixlore.dev>
References: <496303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496303#issuecomment-5743997607
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-496303-to-release-26.05 origin/release-26.05
cd .worktree/backport-496303-to-release-26.05
git switch --create backport-496303-to-release-26.05
git cherry-pick -x 559e22bb5936e9d3f4fb86efecd2f085b3801fc9 805b3b4e03ddc006906d4bf160f0d54ba4d046a4
```
