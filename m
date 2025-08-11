From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton10-10 -> GE-Proton10-11
Date: Mon, 11 Aug 2025 21:09:39 +0000
Message-ID: <432755.c3176904783@nixpkgs.nixlore.dev>
In-Reply-To: <432755@nixpkgs.nixlore.dev>
References: <432755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432755#issuecomment-3176904783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-432755-to-release-25.05 origin/release-25.05
cd .worktree/backport-432755-to-release-25.05
git switch --create backport-432755-to-release-25.05
git cherry-pick -x 9afa01eff6f93529b117c00742b09d70317e511a
```
