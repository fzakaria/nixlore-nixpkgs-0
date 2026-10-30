From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: 1.7.3 -> 1.7.4
Date: Fri, 30 Oct 2026 05:36:37 +0000
Message-ID: <580718.c6515829310@nixpkgs.nixlore.dev>
In-Reply-To: <580718@nixpkgs.nixlore.dev>
References: <580718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580718#issuecomment-6515829310
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580718-to-release-26.05 origin/release-26.05
cd .worktree/backport-580718-to-release-26.05
git switch --create backport-580718-to-release-26.05
git cherry-pick -x 1f1aebb32484b5ab3bc6bb7aee7af1fd2eb122aa
```
