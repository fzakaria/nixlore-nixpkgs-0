From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ssm-agent: 3.3.5068.0 -> 3.3.5226.0
Date: Thu, 27 Aug 2026 12:58:42 +0000
Message-ID: <556959.c5439477592@nixpkgs.nixlore.dev>
In-Reply-To: <556959@nixpkgs.nixlore.dev>
References: <556959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556959#issuecomment-5439477592
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556959-to-release-26.05 origin/release-26.05
cd .worktree/backport-556959-to-release-26.05
git switch --create backport-556959-to-release-26.05
git cherry-pick -x cf20a5063a071d48d099c1dbbbea16317dab48c5
```
