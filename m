From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 150.0b2 -> 150.0b5
Date: Fri, 10 Apr 2026 08:38:14 +0000
Message-ID: <507153.c4222275682@nixpkgs.nixlore.dev>
In-Reply-To: <507153@nixpkgs.nixlore.dev>
References: <507153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507153#issuecomment-4222275682
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507153-to-release-25.11 origin/release-25.11
cd .worktree/backport-507153-to-release-25.11
git switch --create backport-507153-to-release-25.11
git cherry-pick -x 9d738d4092e56e7413105a7f2844af39abe12a41
```
