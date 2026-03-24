From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.6.0 -> 3.6.1
Date: Tue, 24 Mar 2026 02:07:52 +0000
Message-ID: <502753.c4114884044@nixpkgs.nixlore.dev>
In-Reply-To: <502753@nixpkgs.nixlore.dev>
References: <502753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502753#issuecomment-4114884044
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502753-to-release-25.11 origin/release-25.11
cd .worktree/backport-502753-to-release-25.11
git switch --create backport-502753-to-release-25.11
git cherry-pick -x 68c6bc9644c05251c8ea138bdced7baa27c2a050
```
