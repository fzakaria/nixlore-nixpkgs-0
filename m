From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.24.0 -> 1.25.1
Date: Fri, 25 Sep 2026 15:39:18 +0000
Message-ID: <566037.c5835124423@nixpkgs.nixlore.dev>
In-Reply-To: <566037@nixpkgs.nixlore.dev>
References: <566037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566037#issuecomment-5835124423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566037-to-release-26.05 origin/release-26.05
cd .worktree/backport-566037-to-release-26.05
git switch --create backport-566037-to-release-26.05
git cherry-pick -x 04d964df09caf58310d4b1c57edfb37adcc92fe7
```
