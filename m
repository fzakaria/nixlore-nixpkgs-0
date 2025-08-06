From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunatask: 2.1.3 -> 2.1.5
Date: Wed, 06 Aug 2025 08:11:47 +0000
Message-ID: <431244.c3158063690@nixpkgs.nixlore.dev>
In-Reply-To: <431244@nixpkgs.nixlore.dev>
References: <431244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431244#issuecomment-3158063690
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431244-to-release-25.05 origin/release-25.05
cd .worktree/backport-431244-to-release-25.05
git switch --create backport-431244-to-release-25.05
git cherry-pick -x 93a72b31a24253b2a2615038a183ee0c2a82acdb
```
