From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigervnc: 1.16.1 -> 1.16.2
Date: Sat, 04 Apr 2026 07:16:15 +0000
Message-ID: <504811.c4186652569@nixpkgs.nixlore.dev>
In-Reply-To: <504811@nixpkgs.nixlore.dev>
References: <504811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504811#issuecomment-4186652569
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504811-to-release-25.11 origin/release-25.11
cd .worktree/backport-504811-to-release-25.11
git switch --create backport-504811-to-release-25.11
git cherry-pick -x d0ce9ae0705fa8e3e8695bf3f85a0ed0b9efa2bd
```
