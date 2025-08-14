From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agenix-cli: 0.1.0 -> 0.1.2
Date: Thu, 14 Aug 2025 20:14:28 +0000
Message-ID: <432199.c3189754568@nixpkgs.nixlore.dev>
In-Reply-To: <432199@nixpkgs.nixlore.dev>
References: <432199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432199#issuecomment-3189754568
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-432199-to-release-25.05 origin/release-25.05
cd .worktree/backport-432199-to-release-25.05
git switch --create backport-432199-to-release-25.05
git cherry-pick -x 6a656da343b5ee5d7a117ca2ad0a1a28c18690c5 7752e774fe14756d34df9a023bcf7685de66636f
```
