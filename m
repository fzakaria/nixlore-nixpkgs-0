From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 8.5.0 -> 8.6.0
Date: Thu, 17 Sep 2026 01:40:45 +0000
Message-ID: <563200.c5707124022@nixpkgs.nixlore.dev>
In-Reply-To: <563200@nixpkgs.nixlore.dev>
References: <563200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563200#issuecomment-5707124022
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563200-to-release-26.05 origin/release-26.05
cd .worktree/backport-563200-to-release-26.05
git switch --create backport-563200-to-release-26.05
git cherry-pick -x 751918093d4eaf01a0e125f4754555e36f34944d
```
