From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: add patch for CVE-2026-107891
Date: Fri, 23 Oct 2026 05:47:43 +0000
Message-ID: <576916.c6358370337@nixpkgs.nixlore.dev>
In-Reply-To: <576916@nixpkgs.nixlore.dev>
References: <576916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576916#issuecomment-6358370337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576916-to-release-26.05 origin/release-26.05
cd .worktree/backport-576916-to-release-26.05
git switch --create backport-576916-to-release-26.05
git cherry-pick -x cefc7e9a4395a21306e63eeffb3b30bedf63ef53
```
