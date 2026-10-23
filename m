From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: add fetcherVersion 5
Date: Fri, 23 Oct 2026 08:00:10 +0000
Message-ID: <565315.c6360319184@nixpkgs.nixlore.dev>
In-Reply-To: <565315@nixpkgs.nixlore.dev>
References: <565315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565315#issuecomment-6360319184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565315-to-release-26.05 origin/release-26.05
cd .worktree/backport-565315-to-release-26.05
git switch --create backport-565315-to-release-26.05
git cherry-pick -x 6692f1219c57ca8b1e03533b1d21547316c06679
```
