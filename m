From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inklecate: Remove aarch64 as bad platform
Date: Sun, 09 Aug 2026 13:52:40 +0000
Message-ID: <549762.c5231867087@nixpkgs.nixlore.dev>
In-Reply-To: <549762@nixpkgs.nixlore.dev>
References: <549762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549762#issuecomment-5231867087
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-549762-to-release-26.05 origin/release-26.05
cd .worktree/backport-549762-to-release-26.05
git switch --create backport-549762-to-release-26.05
git cherry-pick -x a7c2ee69816490b11a2325eed7eff611747c268e
```
