From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix default MySQL/Percona Server insecure authentication
Date: Mon, 22 Jun 2026 20:58:10 +0000
Message-ID: <534254.c4772987364@nixpkgs.nixlore.dev>
In-Reply-To: <534254@nixpkgs.nixlore.dev>
References: <534254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534254#issuecomment-4772987364
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534254-to-release-26.05 origin/release-26.05
cd .worktree/backport-534254-to-release-26.05
git switch --create backport-534254-to-release-26.05
git cherry-pick -x 1d6947077ee22cd86c0fb7df112f8cfa211ab374
```
