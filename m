From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: Misc cleanup
Date: Sun, 27 Sep 2026 09:27:46 +0000
Message-ID: <567371.c5854644379@nixpkgs.nixlore.dev>
In-Reply-To: <567371@nixpkgs.nixlore.dev>
References: <567371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567371#issuecomment-5854644379
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567371-to-release-26.05 origin/release-26.05
cd .worktree/backport-567371-to-release-26.05
git switch --create backport-567371-to-release-26.05
git cherry-pick -x 85c46e0d56222fb4e0214dbda505f952032724c6 795f334f0756efc2cc5d5da66edd20256291085b 5b1059092b4e74f9761c14db14e449c6a3ebfeca b99a7f357d30e110a8f5033fb550e5c8b47e00ea d06348039d2f459c697294a866ebb0f8860ae547
```
