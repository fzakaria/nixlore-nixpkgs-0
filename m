From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium,chromedriver: 151.0.7922.75 -> 151.0.7922.108
Date: Fri, 07 Aug 2026 01:39:07 +0000
Message-ID: <550022.c5211036813@nixpkgs.nixlore.dev>
In-Reply-To: <550022@nixpkgs.nixlore.dev>
References: <550022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550022#issuecomment-5211036813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550022-to-release-26.05 origin/release-26.05
cd .worktree/backport-550022-to-release-26.05
git switch --create backport-550022-to-release-26.05
git cherry-pick -x df3408a5bc645d307cdaa5fc83e978d2a395ff3b a76bb41fae127ccf1884c45b18fcaaa8969493db
```
