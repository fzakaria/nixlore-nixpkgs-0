From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: 26.2.11 -> 26.3.20
Date: Sat, 21 Mar 2026 18:16:40 +0000
Message-ID: <501808.c4103884517@nixpkgs.nixlore.dev>
In-Reply-To: <501808@nixpkgs.nixlore.dev>
References: <501808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501808#issuecomment-4103884517
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501808-to-release-25.11 origin/release-25.11
cd .worktree/backport-501808-to-release-25.11
git switch --create backport-501808-to-release-25.11
git cherry-pick -x a23a02dc1835abe7a08d161c9981f4c8eaf63ea7
```
