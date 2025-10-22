From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.17.1 -> 0.17.2
Date: Wed, 22 Oct 2025 15:42:59 +0000
Message-ID: <454321.c3433077083@nixpkgs.nixlore.dev>
In-Reply-To: <454321@nixpkgs.nixlore.dev>
References: <454321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454321#issuecomment-3433077083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-454321-to-release-25.05 origin/release-25.05
cd .worktree/backport-454321-to-release-25.05
git switch --create backport-454321-to-release-25.05
git cherry-pick -x 3e89b0f880c6e81e2a9a4a49034669bdb3cdb90a
```
