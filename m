From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: use system CA certificates
Date: Wed, 21 Oct 2026 20:45:59 +0000
Message-ID: <576870.c6326173951@nixpkgs.nixlore.dev>
In-Reply-To: <576870@nixpkgs.nixlore.dev>
References: <576870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576870#issuecomment-6326173951
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-576870-to-release-26.05 origin/release-26.05
cd .worktree/backport-576870-to-release-26.05
git switch --create backport-576870-to-release-26.05
git cherry-pick -x e6b8009606879b0f99642b45391223df76eb79e6
```
