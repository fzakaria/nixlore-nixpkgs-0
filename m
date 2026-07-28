From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyparty: 1.20.18 -> 1.20.19
Date: Tue, 28 Jul 2026 02:40:15 +0000
Message-ID: <546468.c5099312697@nixpkgs.nixlore.dev>
In-Reply-To: <546468@nixpkgs.nixlore.dev>
References: <546468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546468#issuecomment-5099312697
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546468-to-release-26.05 origin/release-26.05
cd .worktree/backport-546468-to-release-26.05
git switch --create backport-546468-to-release-26.05
git cherry-pick -x b58ac64f4211d2d3574e137d0f0fe0775ee95af8
```
