From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 19.2.1 -> 19.5.2
Date: Mon, 02 Nov 2026 09:39:29 +0000
Message-ID: <581307.c6573878550@nixpkgs.nixlore.dev>
In-Reply-To: <581307@nixpkgs.nixlore.dev>
References: <581307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581307#issuecomment-6573878550
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581307-to-release-26.05 origin/release-26.05
cd .worktree/backport-581307-to-release-26.05
git switch --create backport-581307-to-release-26.05
git cherry-pick -x bdf1d26c9fae397f018ebbd068f348dc4cae644d
```
