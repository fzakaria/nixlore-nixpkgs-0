From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2026.920.0 -> 2026.921.0
Date: Mon, 21 Sep 2026 09:35:37 +0000
Message-ID: <565462.c5758384162@nixpkgs.nixlore.dev>
In-Reply-To: <565462@nixpkgs.nixlore.dev>
References: <565462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565462#issuecomment-5758384162
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565462-to-release-26.05 origin/release-26.05
cd .worktree/backport-565462-to-release-26.05
git switch --create backport-565462-to-release-26.05
git cherry-pick -x 3b34e8c1f0ef8fdb1a800eaca0a5263de92e3f18 06547d3037471b155acb742d95f51bf453f6fac0 1f583d7815ae770a6f24786e3ac92f0a1a0d6bf5 175b1f064f71f1ebb8f4db05329c32615a8388fa 95ae17dbf05dc89f942dd454b1686de01e1aa614
```
