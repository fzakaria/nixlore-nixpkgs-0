From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_12: init at 1.12.0
Date: Sun, 01 Nov 2026 23:49:19 +0000
Message-ID: <581676.c6565725398@nixpkgs.nixlore.dev>
In-Reply-To: <581676@nixpkgs.nixlore.dev>
References: <581676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581676#issuecomment-6565725398
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581676-to-release-26.05 origin/release-26.05
cd .worktree/backport-581676-to-release-26.05
git switch --create backport-581676-to-release-26.05
git cherry-pick -x 127003a3680af961dd5ecb1320d95f70d8ab40c8
```
