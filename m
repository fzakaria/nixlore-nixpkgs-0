From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocketchat-desktop: 4.19.0 -> 4.19.1
Date: Mon, 09 Nov 2026 13:38:21 +0000
Message-ID: <583634.c6741446283@nixpkgs.nixlore.dev>
In-Reply-To: <583634@nixpkgs.nixlore.dev>
References: <583634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583634#issuecomment-6741446283
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583634-to-release-26.05 origin/release-26.05
cd .worktree/backport-583634-to-release-26.05
git switch --create backport-583634-to-release-26.05
git cherry-pick -x c72ba9099c8467e173a99088e65b31d90e3ea29d
```
