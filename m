From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 26.1.5 -> 26.2.0
Date: Tue, 01 Sep 2026 22:28:13 +0000
Message-ID: <558753.c5501280423@nixpkgs.nixlore.dev>
In-Reply-To: <558753@nixpkgs.nixlore.dev>
References: <558753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558753#issuecomment-5501280423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558753-to-release-26.05 origin/release-26.05
cd .worktree/backport-558753-to-release-26.05
git switch --create backport-558753-to-release-26.05
git cherry-pick -x e48253706810cf923a84e4c8c12c6c9736660b64
```
