From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: build with nodejs_24
Date: Tue, 03 Nov 2026 18:30:06 +0000
Message-ID: <582180.c6612223435@nixpkgs.nixlore.dev>
In-Reply-To: <582180@nixpkgs.nixlore.dev>
References: <582180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582180#issuecomment-6612223435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582180-to-release-26.05 origin/release-26.05
cd .worktree/backport-582180-to-release-26.05
git switch --create backport-582180-to-release-26.05
git cherry-pick -x 7ac30b35b0c493dbb261a669f929366959d1cf5d
```
