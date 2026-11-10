From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush-lyrics: 7.1.1 -> 7.2.0
Date: Tue, 10 Nov 2026 17:47:41 +0000
Message-ID: <585690.c6774790087@nixpkgs.nixlore.dev>
In-Reply-To: <585690@nixpkgs.nixlore.dev>
References: <585690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585690#issuecomment-6774790087
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585690-to-release-26.05 origin/release-26.05
cd .worktree/backport-585690-to-release-26.05
git switch --create backport-585690-to-release-26.05
git cherry-pick -x 30f9f98fdef06204913ab2a4c9e68489dd0e4680
```
