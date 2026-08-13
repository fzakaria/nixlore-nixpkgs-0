From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal_capi: 0.2.5 -> 0.2.6
Date: Thu, 13 Aug 2026 23:36:07 +0000
Message-ID: <552383.c5287602473@nixpkgs.nixlore.dev>
In-Reply-To: <552383@nixpkgs.nixlore.dev>
References: <552383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552383#issuecomment-5287602473
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552383-to-release-26.05 origin/release-26.05
cd .worktree/backport-552383-to-release-26.05
git switch --create backport-552383-to-release-26.05
git cherry-pick -x 7736d22f64613694319126827130387d5413d704
```
