From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: fix build with wasm-pack 0.15.1
Date: Mon, 02 Nov 2026 11:58:58 +0000
Message-ID: <581089.c6576573710@nixpkgs.nixlore.dev>
In-Reply-To: <581089@nixpkgs.nixlore.dev>
References: <581089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581089#issuecomment-6576573710
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581089-to-release-26.05 origin/release-26.05
cd .worktree/backport-581089-to-release-26.05
git switch --create backport-581089-to-release-26.05
git cherry-pick -x 05a8e263f584147381a0ab9976467a1d8cdf522d
```
