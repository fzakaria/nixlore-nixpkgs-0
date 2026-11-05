From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-tracker: 1.14.6 -> 1.15.1
Date: Thu, 05 Nov 2026 13:05:00 +0000
Message-ID: <583189.c6658720788@nixpkgs.nixlore.dev>
In-Reply-To: <583189@nixpkgs.nixlore.dev>
References: <583189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583189#issuecomment-6658720788
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583189-to-release-26.05 origin/release-26.05
cd .worktree/backport-583189-to-release-26.05
git switch --create backport-583189-to-release-26.05
git cherry-pick -x 2d2afe8e39e0d0da2b4e959f5bd053fe42d2d548
```
