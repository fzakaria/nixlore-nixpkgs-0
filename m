From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx.tests: migrate most to nspawn containers
Date: Sun, 28 Jun 2026 02:22:50 +0000
Message-ID: <536169.c4824210865@nixpkgs.nixlore.dev>
In-Reply-To: <536169@nixpkgs.nixlore.dev>
References: <536169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536169#issuecomment-4824210865
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536169-to-release-26.05 origin/release-26.05
cd .worktree/backport-536169-to-release-26.05
git switch --create backport-536169-to-release-26.05
git cherry-pick -x b767296f886cf7a6fe23f913f58bfdd9d18e6e10
```
