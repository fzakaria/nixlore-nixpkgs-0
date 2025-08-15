From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexRaw: 1.41.9.9961-46083195d -> 1.42.1.10060-4e8b05daf
Date: Fri, 15 Aug 2025 16:02:00 +0000
Message-ID: <433769.c3192021518@nixpkgs.nixlore.dev>
In-Reply-To: <433769@nixpkgs.nixlore.dev>
References: <433769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433769#issuecomment-3192021518
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433769-to-release-25.05 origin/release-25.05
cd .worktree/backport-433769-to-release-25.05
git switch --create backport-433769-to-release-25.05
git cherry-pick -x 8f0683b64e1d8081729724bb82b233e993193ff5
```
