From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc-ide: 2.10.0 -> 2.10.1
Date: Mon, 31 Aug 2026 14:08:30 +0000
Message-ID: <558287.c5479553161@nixpkgs.nixlore.dev>
In-Reply-To: <558287@nixpkgs.nixlore.dev>
References: <558287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558287#issuecomment-5479553161
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558287-to-release-26.05 origin/release-26.05
cd .worktree/backport-558287-to-release-26.05
git switch --create backport-558287-to-release-26.05
git cherry-pick -x 00a680d7991986d019e11f434f6ff1fc128fe113
```
