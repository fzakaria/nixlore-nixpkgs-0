From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rchitect: 0.4.10 -> 0.5.2, python3Packages.radian: 0.6.15 -> 0.7.1, radianWrapper: Convert to structuredAttrs
Date: Thu, 22 Oct 2026 17:04:12 +0000
Message-ID: <574718.c6346520589@nixpkgs.nixlore.dev>
In-Reply-To: <574718@nixpkgs.nixlore.dev>
References: <574718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574718#issuecomment-6346520589
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574718-to-release-26.05 origin/release-26.05
cd .worktree/backport-574718-to-release-26.05
git switch --create backport-574718-to-release-26.05
git cherry-pick -x cfb5748d8e7ccb5763429fb54c033422121aa531 8ee8855c82af150c6b7d81e491b61fc439cc40ae a03319104dce90a4aee437e387bc77c34b954c33
```
