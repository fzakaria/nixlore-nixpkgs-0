From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.28 -> 0.2.29
Date: Tue, 10 Feb 2026 16:43:44 +0000
Message-ID: <489076.c3879249440@nixpkgs.nixlore.dev>
In-Reply-To: <489076@nixpkgs.nixlore.dev>
References: <489076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489076#issuecomment-3879249440
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489076-to-release-25.11 origin/release-25.11
cd .worktree/backport-489076-to-release-25.11
git switch --create backport-489076-to-release-25.11
git cherry-pick -x 7bef3c5db8c645d62d419a21bdafdd3b3c1b5e85
```
