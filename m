From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mktoc: 5.0.0 -> 5.1.1
Date: Sun, 04 Jan 2026 17:06:56 +0000
Message-ID: <476587.c3708255794@nixpkgs.nixlore.dev>
In-Reply-To: <476587@nixpkgs.nixlore.dev>
References: <476587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476587#issuecomment-3708255794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476587-to-release-25.11 origin/release-25.11
cd .worktree/backport-476587-to-release-25.11
git switch --create backport-476587-to-release-25.11
git cherry-pick -x 3a9d78a20603e95e5f894f8e8415ee115f6cd2b9
```
