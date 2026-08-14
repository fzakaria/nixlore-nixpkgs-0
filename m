From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: 1.0.0 -> 1.1.0
Date: Fri, 14 Aug 2026 11:30:43 +0000
Message-ID: <551157.c5292795191@nixpkgs.nixlore.dev>
In-Reply-To: <551157@nixpkgs.nixlore.dev>
References: <551157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551157#issuecomment-5292795191
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551157-to-release-26.05 origin/release-26.05
cd .worktree/backport-551157-to-release-26.05
git switch --create backport-551157-to-release-26.05
git cherry-pick -x b260a4080d0d1d5572d82fb474f1482bb7908fd3
```
