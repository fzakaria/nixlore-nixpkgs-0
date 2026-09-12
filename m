From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headplane: 0.6.3 -> 0.7.0, inherit headplane-agent from headplane, nixos/headplane: clean up deprecated options
Date: Sat, 12 Sep 2026 02:50:20 +0000
Message-ID: <538802.c5642971880@nixpkgs.nixlore.dev>
In-Reply-To: <538802@nixpkgs.nixlore.dev>
References: <538802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538802#issuecomment-5642971880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-538802-to-release-26.05 origin/release-26.05
cd .worktree/backport-538802-to-release-26.05
git switch --create backport-538802-to-release-26.05
git cherry-pick -x a75101a46ba453bf73063110815519bbc8a9ddb9
```
