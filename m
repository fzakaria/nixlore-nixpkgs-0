From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktree: 0.11.0 -> 1.5.0
Date: Fri, 04 Dec 2026 11:57:17 +0000
Message-ID: <595017.c7410775575@nixpkgs.nixlore.dev>
In-Reply-To: <595017@nixpkgs.nixlore.dev>
References: <595017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595017#issuecomment-7410775575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595017-to-release-26.05 origin/release-26.05
cd .worktree/backport-595017-to-release-26.05
git switch --create backport-595017-to-release-26.05
git cherry-pick -x 07ead5db9d5dc084a0ed0a28b4b591720a0913f4
```
