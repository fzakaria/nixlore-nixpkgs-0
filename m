From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfmigrate: 0.4.4 -> 0.4.5
Date: Mon, 11 May 2026 11:45:11 +0000
Message-ID: <518956.c4420367403@nixpkgs.nixlore.dev>
In-Reply-To: <518956@nixpkgs.nixlore.dev>
References: <518956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518956#issuecomment-4420367403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518956-to-release-25.11 origin/release-25.11
cd .worktree/backport-518956-to-release-25.11
git switch --create backport-518956-to-release-25.11
git cherry-pick -x c4bf4309e025c1709fabf7adbbc000460a909601
```
