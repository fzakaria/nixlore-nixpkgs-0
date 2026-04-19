From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 2.2.2 -> 2.2.3
Date: Sun, 19 Apr 2026 21:29:50 +0000
Message-ID: <508437.c4276860437@nixpkgs.nixlore.dev>
In-Reply-To: <508437@nixpkgs.nixlore.dev>
References: <508437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508437#issuecomment-4276860437
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508437-to-release-25.11 origin/release-25.11
cd .worktree/backport-508437-to-release-25.11
git switch --create backport-508437-to-release-25.11
git cherry-pick -x 138dd5f368423378cc29310d7baac233ea722472
```
