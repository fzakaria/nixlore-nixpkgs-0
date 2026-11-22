From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldpd: 1.0.22 -> 1.0.23
Date: Sun, 22 Nov 2026 04:41:00 +0000
Message-ID: <584092.c7074316204@nixpkgs.nixlore.dev>
In-Reply-To: <584092@nixpkgs.nixlore.dev>
References: <584092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584092#issuecomment-7074316204
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584092-to-release-26.05 origin/release-26.05
cd .worktree/backport-584092-to-release-26.05
git switch --create backport-584092-to-release-26.05
git cherry-pick -x dd6d3d5e8b50f2c09a8507f0b616dab987df5e24 057b3b92a519557abb770fa182626bcd4e68a2b1
```
