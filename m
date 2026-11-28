From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.15.3 -> 1.16.0
Date: Sat, 28 Nov 2026 18:07:45 +0000
Message-ID: <594379.c7243552486@nixpkgs.nixlore.dev>
In-Reply-To: <594379@nixpkgs.nixlore.dev>
References: <594379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594379#issuecomment-7243552486
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-594379-to-release-26.05 origin/release-26.05
cd .worktree/backport-594379-to-release-26.05
git switch --create backport-594379-to-release-26.05
git cherry-pick -x 698c2b6e8e5656f6a0dbdca9c49abf43b3ee049a
```
