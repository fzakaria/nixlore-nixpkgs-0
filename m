From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-authentication-service: 0.19.0 -> 0.20.0
Date: Wed, 06 Aug 2025 19:45:10 +0000
Message-ID: <431271.c3161377550@nixpkgs.nixlore.dev>
In-Reply-To: <431271@nixpkgs.nixlore.dev>
References: <431271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431271#issuecomment-3161377550
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431271-to-release-25.05 origin/release-25.05
cd .worktree/backport-431271-to-release-25.05
git switch --create backport-431271-to-release-25.05
git cherry-pick -x 25fb6b71b2fe8f0bc6625504ced8af0ada6a8406 93f474f607a7774cadeaf9b1ee3dc8a8a043ce74
```
