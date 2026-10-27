From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.rebar3: 3.27.3 -> 3.28.0
Date: Tue, 27 Oct 2026 01:03:08 +0000
Message-ID: <579064.c6431110547@nixpkgs.nixlore.dev>
In-Reply-To: <579064@nixpkgs.nixlore.dev>
References: <579064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579064#issuecomment-6431110547
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579064-to-release-26.05 origin/release-26.05
cd .worktree/backport-579064-to-release-26.05
git switch --create backport-579064-to-release-26.05
git cherry-pick -x 6325e62141eb559a469d86e95541a21108e5ff09
```
