From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.urllib3-future: 2.14.908 -> 2.15.900
Date: Sun, 21 Dec 2025 12:01:42 +0000
Message-ID: <472933.c3678731493@nixpkgs.nixlore.dev>
In-Reply-To: <472933@nixpkgs.nixlore.dev>
References: <472933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472933#issuecomment-3678731493
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472933-to-release-25.11 origin/release-25.11
cd .worktree/backport-472933-to-release-25.11
git switch --create backport-472933-to-release-25.11
git cherry-pick -x d4d006b1f3119bf7c5d9fdee979ae7ef1760dd37
```
