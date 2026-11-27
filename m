From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: 2.37.0 -> 2.42.0
Date: Fri, 27 Nov 2026 08:30:10 +0000
Message-ID: <593976.c7213605821@nixpkgs.nixlore.dev>
In-Reply-To: <593976@nixpkgs.nixlore.dev>
References: <593976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593976#issuecomment-7213605821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593976-to-release-26.05 origin/release-26.05
cd .worktree/backport-593976-to-release-26.05
git switch --create backport-593976-to-release-26.05
git cherry-pick -x 7ab65af0898288fdcfbf7e3923fc147e746e8c54
```
