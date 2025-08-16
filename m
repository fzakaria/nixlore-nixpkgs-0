From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.7 -> 0.10.8
Date: Sat, 16 Aug 2025 06:27:54 +0000
Message-ID: <433559.c3193439927@nixpkgs.nixlore.dev>
In-Reply-To: <433559@nixpkgs.nixlore.dev>
References: <433559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433559#issuecomment-3193439927
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-433559-to-release-25.05 origin/release-25.05
cd .worktree/backport-433559-to-release-25.05
git switch --create backport-433559-to-release-25.05
git cherry-pick -x 8adb724b0a4bec3018b5129259d451cd498e4155
```
