From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.4.2 -> 4.5.2
Date: Tue, 07 Apr 2026 09:36:29 +0000
Message-ID: <507118.c4198004547@nixpkgs.nixlore.dev>
In-Reply-To: <507118@nixpkgs.nixlore.dev>
References: <507118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507118#issuecomment-4198004547
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507118-to-release-25.11 origin/release-25.11
cd .worktree/backport-507118-to-release-25.11
git switch --create backport-507118-to-release-25.11
git cherry-pick -x f16ece0769d4c40910d6dd86285b2c47ed868b35
```
