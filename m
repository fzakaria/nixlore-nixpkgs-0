From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mercurial: 7.2.4 -> 7.2.6
Date: Fri, 04 Dec 2026 22:41:26 +0000
Message-ID: <597676.c7426227851@nixpkgs.nixlore.dev>
In-Reply-To: <597676@nixpkgs.nixlore.dev>
References: <597676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597676#issuecomment-7426227851
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-597676-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-597676-to-staging-26.11
git switch --create backport-597676-to-staging-26.11
git cherry-pick -x 4927cf152edac1866a3fad7b0c44975e6873eb38
```
