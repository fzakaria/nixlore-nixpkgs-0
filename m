From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siyuan: 3.7.3 -> 3.8.2
Date: Sun, 06 Sep 2026 22:17:38 +0000
Message-ID: <556604.c5562569995@nixpkgs.nixlore.dev>
In-Reply-To: <556604@nixpkgs.nixlore.dev>
References: <556604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556604#issuecomment-5562569995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-556604-to-release-26.05 origin/release-26.05
cd .worktree/backport-556604-to-release-26.05
git switch --create backport-556604-to-release-26.05
git cherry-pick -x f937c968950f396ccafe4e2e1833f676e0feac70 5468954b744cea3c2e01d0e5b1653a19a371469b
```
