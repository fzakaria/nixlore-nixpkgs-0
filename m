From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Mon, 15 Sep 2025 14:33:28 +0000
Message-ID: <439255.c3292495256@nixpkgs.nixlore.dev>
In-Reply-To: <439255@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#issuecomment-3292495256
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439255-to-release-25.05 origin/release-25.05
cd .worktree/backport-439255-to-release-25.05
git switch --create backport-439255-to-release-25.05
git cherry-pick -x e3f583c5bf44c1bf8f62ae2e2dae2b65e7ca0500 63e6fc4c4324cb39bd60216cda658e4650add631 6d90bae447d390a76c997407783cc9b249236df6
```
