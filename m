From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.115 -> 1.1.0
Date: Fri, 04 Dec 2026 12:09:26 +0000
Message-ID: <596203.c7411049421@nixpkgs.nixlore.dev>
In-Reply-To: <596203@nixpkgs.nixlore.dev>
References: <596203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596203#issuecomment-7411049421
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-596203-to-release-26.11 origin/release-26.11
cd .worktree/backport-596203-to-release-26.11
git switch --create backport-596203-to-release-26.11
git cherry-pick -x 62cd32b79b19041bd8b070a3bcb65d0b7d176f23
```
