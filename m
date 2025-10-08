From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.20.3 -> 1.20.4
Date: Wed, 08 Oct 2025 07:56:22 +0000
Message-ID: <448978.c3380199747@nixpkgs.nixlore.dev>
In-Reply-To: <448978@nixpkgs.nixlore.dev>
References: <448978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448978#issuecomment-3380199747
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448978-to-release-25.05 origin/release-25.05
cd .worktree/backport-448978-to-release-25.05
git switch --create backport-448978-to-release-25.05
git cherry-pick -x 48ae04acea8c1c7ad610360c43c3fb3e68585348
```
