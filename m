From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 27.0.2-58673 -> 27.0.3-58680
Date: Sat, 17 Oct 2026 09:17:09 +0000
Message-ID: <574838.c6232191485@nixpkgs.nixlore.dev>
In-Reply-To: <574838@nixpkgs.nixlore.dev>
References: <574838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574838#issuecomment-6232191485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574838-to-release-26.05 origin/release-26.05
cd .worktree/backport-574838-to-release-26.05
git switch --create backport-574838-to-release-26.05
git cherry-pick -x f71f948c98f80039698d11d92c7674ba49079cab
```
