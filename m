From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.14.0 -> 9.15.0
Date: Wed, 07 Oct 2026 01:35:46 +0000
Message-ID: <566874.c6028993008@nixpkgs.nixlore.dev>
In-Reply-To: <566874@nixpkgs.nixlore.dev>
References: <566874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566874#issuecomment-6028993008
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566874-to-release-26.05 origin/release-26.05
cd .worktree/backport-566874-to-release-26.05
git switch --create backport-566874-to-release-26.05
git cherry-pick -x 7acbd4e9bb73ddac72b069acd7997530ad520f9b
```
