From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-beta-unwrapped: 152.0b10 -> 153.0b13; firefox-devedition-unwrapped: 153.0b11 -> 153.0b13
Date: Fri, 17 Jul 2026 05:44:13 +0000
Message-ID: <537915.c4999400407@nixpkgs.nixlore.dev>
In-Reply-To: <537915@nixpkgs.nixlore.dev>
References: <537915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537915#issuecomment-4999400407
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537915-to-release-26.05 origin/release-26.05
cd .worktree/backport-537915-to-release-26.05
git switch --create backport-537915-to-release-26.05
git cherry-pick -x 38de0900df94ab0de033923d7359107403910b1e f4f8338f0eed090c91b59755ddd1b6a8f8d965ad ffb5b4b00089f53578e47d4030d8f62cf2960fdc
```
