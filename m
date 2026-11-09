From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "wails: 2.17.0 -> 3.1.0"
Date: Mon, 09 Nov 2026 12:32:33 +0000
Message-ID: <584561.c6740142548@nixpkgs.nixlore.dev>
In-Reply-To: <584561@nixpkgs.nixlore.dev>
References: <584561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584561#issuecomment-6740142548
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584561-to-release-26.05 origin/release-26.05
cd .worktree/backport-584561-to-release-26.05
git switch --create backport-584561-to-release-26.05
git cherry-pick -x 5e7ba170c2a7f2d983192fa425a9d262c7f38df6 31498f9f29602bb294bc985f32312365833ff240
```
