From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 26.06.9 -> 26.06.10
Date: Thu, 05 Nov 2026 11:15:55 +0000
Message-ID: <583251.c6656597553@nixpkgs.nixlore.dev>
In-Reply-To: <583251@nixpkgs.nixlore.dev>
References: <583251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583251#issuecomment-6656597553
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583251-to-release-26.05 origin/release-26.05
cd .worktree/backport-583251-to-release-26.05
git switch --create backport-583251-to-release-26.05
git cherry-pick -x 7ebc8a799cd77946421edcab192fc42eeea40ff6
```
