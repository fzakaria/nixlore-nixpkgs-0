From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert ".github: Bump actions/checkout from 6.0.3 to 7.0.1"
Date: Mon, 27 Jul 2026 20:34:52 +0000
Message-ID: <546423.c5096520314@nixpkgs.nixlore.dev>
In-Reply-To: <546423@nixpkgs.nixlore.dev>
References: <546423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546423#issuecomment-5096520314
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546423-to-release-26.05 origin/release-26.05
cd .worktree/backport-546423-to-release-26.05
git switch --create backport-546423-to-release-26.05
git cherry-pick -x efa8264ee0bc05b552a9a4c60db8b5cc16fe3625
```
