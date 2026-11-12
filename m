From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.social-auth-core: fix build
Date: Thu, 12 Nov 2026 08:59:42 +0000
Message-ID: <586316.c6819288620@nixpkgs.nixlore.dev>
In-Reply-To: <586316@nixpkgs.nixlore.dev>
References: <586316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586316#issuecomment-6819288620
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586316-to-release-26.05 origin/release-26.05
cd .worktree/backport-586316-to-release-26.05
git switch --create backport-586316-to-release-26.05
git cherry-pick -x 68eee034f80c63b260d1219c7364330ab9c9a5be 0381d7f27631981e737ab62d5d574e81a721e758
```
