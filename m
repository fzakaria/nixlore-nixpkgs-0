From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: update electron 36 -> 37
Date: Sun, 09 Nov 2025 14:07:04 +0000
Message-ID: <460058.c3508389428@nixpkgs.nixlore.dev>
In-Reply-To: <460058@nixpkgs.nixlore.dev>
References: <460058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460058#issuecomment-3508389428
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460058-to-release-25.05 origin/release-25.05
cd .worktree/backport-460058-to-release-25.05
git switch --create backport-460058-to-release-25.05
git cherry-pick -x c0886dcd92cf588822859d60dce39ee29c710fdb
```
