From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprojectm: 4.1.7 -> 4.1.8
Date: Wed, 07 Oct 2026 07:37:44 +0000
Message-ID: <570901.c6033287865@nixpkgs.nixlore.dev>
In-Reply-To: <570901@nixpkgs.nixlore.dev>
References: <570901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570901#issuecomment-6033287865
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-570901-to-release-26.05 origin/release-26.05
cd .worktree/backport-570901-to-release-26.05
git switch --create backport-570901-to-release-26.05
git cherry-pick -x db7e69a3510f44032ae59ba5b7a0bdeb49a98bd4
```
