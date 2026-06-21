From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nocturne: 1.2.2 -> 1.3.0
Date: Sun, 21 Jun 2026 23:02:40 +0000
Message-ID: <533164.c4763559339@nixpkgs.nixlore.dev>
In-Reply-To: <533164@nixpkgs.nixlore.dev>
References: <533164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533164#issuecomment-4763559339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533164-to-release-26.05 origin/release-26.05
cd .worktree/backport-533164-to-release-26.05
git switch --create backport-533164-to-release-26.05
git cherry-pick -x 187f1439f795f284db84a2a796c268b66544b67e
```
