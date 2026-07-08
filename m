From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-go: 0-unstable-2026-06-25 -> 7.0.2
Date: Wed, 08 Jul 2026 22:39:37 +0000
Message-ID: <539661.c4919833778@nixpkgs.nixlore.dev>
In-Reply-To: <539661@nixpkgs.nixlore.dev>
References: <539661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539661#issuecomment-4919833778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539661-to-release-26.05 origin/release-26.05
cd .worktree/backport-539661-to-release-26.05
git switch --create backport-539661-to-release-26.05
git cherry-pick -x 37cee940fb6189f93930800d9cddfe0ef75c72f8
```
