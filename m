From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picgo: 2.5.2 -> 2.5.3
Date: Fri, 20 Mar 2026 11:08:25 +0000
Message-ID: <499496.c4097289319@nixpkgs.nixlore.dev>
In-Reply-To: <499496@nixpkgs.nixlore.dev>
References: <499496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499496#issuecomment-4097289319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499496-to-release-25.11 origin/release-25.11
cd .worktree/backport-499496-to-release-25.11
git switch --create backport-499496-to-release-25.11
git cherry-pick -x 97343639dc28cef307d6c8876b42188d9083de93
```
