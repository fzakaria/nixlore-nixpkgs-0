From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: add riscv64-linux support
Date: Wed, 19 Aug 2026 23:27:41 +0000
Message-ID: <553781.c5349229733@nixpkgs.nixlore.dev>
In-Reply-To: <553781@nixpkgs.nixlore.dev>
References: <553781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553781#issuecomment-5349229733
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553781-to-release-26.05 origin/release-26.05
cd .worktree/backport-553781-to-release-26.05
git switch --create backport-553781-to-release-26.05
git cherry-pick -x 50180790e479edc1ca32da7dd333e0ec397a3c5a
```
