From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: 2.12.1 -> 2.12.2, unpin nodejs
Date: Mon, 04 May 2026 20:26:47 +0000
Message-ID: <515399.c4374238592@nixpkgs.nixlore.dev>
In-Reply-To: <515399@nixpkgs.nixlore.dev>
References: <515399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515399#issuecomment-4374238592
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515399-to-release-25.11 origin/release-25.11
cd .worktree/backport-515399-to-release-25.11
git switch --create backport-515399-to-release-25.11
git cherry-pick -x 520b47aa268b5aa42f31e9fcfcc3baf98a93a746 2dafc1ccfb9642be3d614d87a999146f764e197f
```
