From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unearth: fix CVE-2026-73030
Date: Thu, 13 Aug 2026 20:21:02 +0000
Message-ID: <551542.c5285943041@nixpkgs.nixlore.dev>
In-Reply-To: <551542@nixpkgs.nixlore.dev>
References: <551542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551542#issuecomment-5285943041
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551542-to-release-26.05 origin/release-26.05
cd .worktree/backport-551542-to-release-26.05
git switch --create backport-551542-to-release-26.05
git cherry-pick -x a34877a5d64ecf457971af72c6dd5f5858320eee
```
