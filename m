From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_11: 11.3.0 -> 11.4.0
Date: Thu, 28 May 2026 15:28:39 +0000
Message-ID: <524867.c4565655754@nixpkgs.nixlore.dev>
In-Reply-To: <524867@nixpkgs.nixlore.dev>
References: <524867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524867#issuecomment-4565655754
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-524867-to-release-26.05 origin/release-26.05
cd .worktree/backport-524867-to-release-26.05
git switch --create backport-524867-to-release-26.05
git cherry-pick -x 679376812677c9fe8c9e5d7c436e408d69609f28
```
