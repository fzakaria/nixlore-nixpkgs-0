From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.5.0 -> 26.6.1
Date: Tue, 28 Jul 2026 13:11:12 +0000
Message-ID: <539053.c5104573182@nixpkgs.nixlore.dev>
In-Reply-To: <539053@nixpkgs.nixlore.dev>
References: <539053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539053#issuecomment-5104573182
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539053-to-release-26.05 origin/release-26.05
cd .worktree/backport-539053-to-release-26.05
git switch --create backport-539053-to-release-26.05
git cherry-pick -x 5afd8968d409d0815473aa0cdb1810bc965e1e97
```
