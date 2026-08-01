From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd*: update
Date: Sat, 01 Aug 2026 13:44:38 +0000
Message-ID: <545040.c5151686266@nixpkgs.nixlore.dev>
In-Reply-To: <545040@nixpkgs.nixlore.dev>
References: <545040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545040#issuecomment-5151686266
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545040-to-release-26.05 origin/release-26.05
cd .worktree/backport-545040-to-release-26.05
git switch --create backport-545040-to-release-26.05
git cherry-pick -x 6d32bd9e9c4b5a9842b0f7855f7ee3de0ff6cccd a94cc7f6b43d6bff11665a9cbc14436e9c4b8c0f
```
