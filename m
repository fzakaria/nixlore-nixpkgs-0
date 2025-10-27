From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: 8u462-b08 -> 8u472-b08
Date: Mon, 27 Oct 2025 08:57:42 +0000
Message-ID: <455435.c3450154569@nixpkgs.nixlore.dev>
In-Reply-To: <455435@nixpkgs.nixlore.dev>
References: <455435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455435#issuecomment-3450154569
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455435-to-release-25.05 origin/release-25.05
cd .worktree/backport-455435-to-release-25.05
git switch --create backport-455435-to-release-25.05
git cherry-pick -x b98a7b453975b2b0e6cc70430d1dba2cffb899bd
```
