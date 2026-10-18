From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.24.2793 -> 0.24.2864
Date: Sun, 18 Oct 2026 07:49:11 +0000
Message-ID: <574808.c6247309515@nixpkgs.nixlore.dev>
In-Reply-To: <574808@nixpkgs.nixlore.dev>
References: <574808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574808#issuecomment-6247309515
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574808-to-release-26.05 origin/release-26.05
cd .worktree/backport-574808-to-release-26.05
git switch --create backport-574808-to-release-26.05
git cherry-pick -x 8311c0c601e03d9aad7623c4622704ab574eaa78
```
