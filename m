From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: 1.3.4 -> 1.4.0
Date: Fri, 28 Aug 2026 07:34:18 +0000
Message-ID: <555433.c5449759841@nixpkgs.nixlore.dev>
In-Reply-To: <555433@nixpkgs.nixlore.dev>
References: <555433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555433#issuecomment-5449759841
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555433-to-release-26.05 origin/release-26.05
cd .worktree/backport-555433-to-release-26.05
git switch --create backport-555433-to-release-26.05
git cherry-pick -x 86111a972aefed5675531bd061140b90e8c01df4
```
