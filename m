From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 13.0.4 -> 14.0.0
Date: Thu, 15 Jan 2026 22:38:11 +0000
Message-ID: <480404.c3757232101@nixpkgs.nixlore.dev>
In-Reply-To: <480404@nixpkgs.nixlore.dev>
References: <480404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480404#issuecomment-3757232101
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480404-to-release-25.11 origin/release-25.11
cd .worktree/backport-480404-to-release-25.11
git switch --create backport-480404-to-release-25.11
git cherry-pick -x 186564cb8020c9ee52499fffaa5e0c799f82e15d
```
