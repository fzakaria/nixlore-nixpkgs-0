From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmirage: 3.3.1 -> 3.3.2
Date: Thu, 18 Jun 2026 18:20:31 +0000
Message-ID: <490889.c4744921232@nixpkgs.nixlore.dev>
In-Reply-To: <490889@nixpkgs.nixlore.dev>
References: <490889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490889#issuecomment-4744921232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-490889-to-release-26.05 origin/release-26.05
cd .worktree/backport-490889-to-release-26.05
git switch --create backport-490889-to-release-26.05
git cherry-pick -x b1eee66ee36b7b1e23718a280b022bd89c4e9657
```
