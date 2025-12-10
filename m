From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Wed, 10 Dec 2025 06:18:20 +0000
Message-ID: <467142.c3635567128@nixpkgs.nixlore.dev>
In-Reply-To: <467142@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#issuecomment-3635567128
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467142-to-release-25.11 origin/release-25.11
cd .worktree/backport-467142-to-release-25.11
git switch --create backport-467142-to-release-25.11
git cherry-pick -x 4efbf5545968d629f125be806182ef415db7ad7c
```
