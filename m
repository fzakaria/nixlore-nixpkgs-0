From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filterpath: 1.0.3 -> 1.0.4
Date: Sat, 03 Jan 2026 03:14:19 +0000
Message-ID: <476477.c3706646195@nixpkgs.nixlore.dev>
In-Reply-To: <476477@nixpkgs.nixlore.dev>
References: <476477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476477#issuecomment-3706646195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476477-to-release-25.11 origin/release-25.11
cd .worktree/backport-476477-to-release-25.11
git switch --create backport-476477-to-release-25.11
git cherry-pick -x 4471c23f532f72b62c041316d0f47d04bb73c21e cacaf6d7b154d25d3f84cd32a217dc8cd5a42e38
```
