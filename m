From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: 1.12.3 -> 1.12.4
Date: Fri, 16 Oct 2026 21:38:30 +0000
Message-ID: <574938.c6225193084@nixpkgs.nixlore.dev>
In-Reply-To: <574938@nixpkgs.nixlore.dev>
References: <574938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574938#issuecomment-6225193084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574938-to-release-26.05 origin/release-26.05
cd .worktree/backport-574938-to-release-26.05
git switch --create backport-574938-to-release-26.05
git cherry-pick -x f66cc68b69e94d82bffd295536f63b23d67fd30e
```
