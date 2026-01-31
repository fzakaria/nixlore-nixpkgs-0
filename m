From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME updates 2026-01-24
Date: Sat, 31 Jan 2026 14:23:19 +0000
Message-ID: <483366.c3828614543@nixpkgs.nixlore.dev>
In-Reply-To: <483366@nixpkgs.nixlore.dev>
References: <483366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483366#issuecomment-3828614543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483366-to-release-25.11 origin/release-25.11
cd .worktree/backport-483366-to-release-25.11
git switch --create backport-483366-to-release-25.11
git cherry-pick -x f906295f0c10d344386449ca90d282f95b8ee377 9121ec4d9483f2cedfe07b63bd1b6e2ceca2bc7c 7f3bca80c2d91e880a26faecf3b09acf64915721 b90b0db0d69232bb7c95390c5e2a930915521c17
```
