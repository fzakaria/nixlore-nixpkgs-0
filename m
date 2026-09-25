From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: 9.5.0 -> 9.6.80
Date: Fri, 25 Sep 2026 20:01:03 +0000
Message-ID: <566936.c5838739427@nixpkgs.nixlore.dev>
In-Reply-To: <566936@nixpkgs.nixlore.dev>
References: <566936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566936#issuecomment-5838739427
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566936-to-release-26.05 origin/release-26.05
cd .worktree/backport-566936-to-release-26.05
git switch --create backport-566936-to-release-26.05
git cherry-pick -x d08a069e9836bea10545fb7078d413a562cb858a
```
