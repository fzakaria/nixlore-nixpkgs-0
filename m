From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 16.9.4 -> 17.0.2
Date: Thu, 29 Jan 2026 01:50:38 +0000
Message-ID: <483752.c3814897965@nixpkgs.nixlore.dev>
In-Reply-To: <483752@nixpkgs.nixlore.dev>
References: <483752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483752#issuecomment-3814897965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-483752-to-release-25.11 origin/release-25.11
cd .worktree/backport-483752-to-release-25.11
git switch --create backport-483752-to-release-25.11
git cherry-pick -x 182979b6fae7fa31c7ff0e58f8a632e34de06707
```
