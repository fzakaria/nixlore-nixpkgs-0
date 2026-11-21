From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapzap: 6.5.2.4 -> 6.5.2.5
Date: Sat, 21 Nov 2026 18:26:45 +0000
Message-ID: <538379.c7067259929@nixpkgs.nixlore.dev>
In-Reply-To: <538379@nixpkgs.nixlore.dev>
References: <538379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538379#issuecomment-7067259929
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-538379-to-release-26.05 origin/release-26.05
cd .worktree/backport-538379-to-release-26.05
git switch --create backport-538379-to-release-26.05
git cherry-pick -x 91e34a3c20f3fa9b419d0657dc1b7f3526935363
```
