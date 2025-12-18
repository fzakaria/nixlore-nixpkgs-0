From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.33.1 -> 1.33.2
Date: Thu, 18 Dec 2025 10:54:27 +0000
Message-ID: <471958.c3669683421@nixpkgs.nixlore.dev>
In-Reply-To: <471958@nixpkgs.nixlore.dev>
References: <471958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471958#issuecomment-3669683421
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471958-to-release-25.11 origin/release-25.11
cd .worktree/backport-471958-to-release-25.11
git switch --create backport-471958-to-release-25.11
git cherry-pick -x 03ced8646b3ea8835af63c846165fd444440b556
```
