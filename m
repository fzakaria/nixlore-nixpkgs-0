From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.5.3 -> 4.6.0
Date: Sun, 17 May 2026 18:25:05 +0000
Message-ID: <521326.c4472080536@nixpkgs.nixlore.dev>
In-Reply-To: <521326@nixpkgs.nixlore.dev>
References: <521326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521326#issuecomment-4472080536
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521326-to-release-25.11 origin/release-25.11
cd .worktree/backport-521326-to-release-25.11
git switch --create backport-521326-to-release-25.11
git cherry-pick -x 95c4d71846bc9b792d0a9f6b842156610dd7ac05
```
