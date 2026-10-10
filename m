From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Sat, 10 Oct 2026 09:34:13 +0000
Message-ID: <572207.c6096169017@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207#issuecomment-6096169017
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-572207-to-release-26.05 origin/release-26.05
cd .worktree/backport-572207-to-release-26.05
git switch --create backport-572207-to-release-26.05
git cherry-pick -x 8b03ce07d61627b8ddc201cb50d9d13adcc5f77a 5e70f36b6ad677f95111af6cc26be82f540a161c ed0289833b861e50ce84950a21cbfccc10b7f78c
```
