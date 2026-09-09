From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.14.0 -> 0.15.0
Date: Wed, 09 Sep 2026 09:21:22 +0000
Message-ID: <546266.c5599516445@nixpkgs.nixlore.dev>
In-Reply-To: <546266@nixpkgs.nixlore.dev>
References: <546266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546266#issuecomment-5599516445
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-546266-to-release-26.05 origin/release-26.05
cd .worktree/backport-546266-to-release-26.05
git switch --create backport-546266-to-release-26.05
git cherry-pick -x c5728b82cf210517e374077cc85023cc6ede677f
```
