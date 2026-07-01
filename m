From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: add matrix team to maintainers
Date: Wed, 01 Jul 2026 07:49:23 +0000
Message-ID: <536915.c4851663360@nixpkgs.nixlore.dev>
In-Reply-To: <536915@nixpkgs.nixlore.dev>
References: <536915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536915#issuecomment-4851663360
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536915-to-release-26.05 origin/release-26.05
cd .worktree/backport-536915-to-release-26.05
git switch --create backport-536915-to-release-26.05
git cherry-pick -x 0e8889de25fafc1e376be3787e4d1b67e9ae3263
```
