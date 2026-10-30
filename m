From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.22.2 -> 0.22.3
Date: Fri, 30 Oct 2026 17:50:02 +0000
Message-ID: <579245.c6529631110@nixpkgs.nixlore.dev>
In-Reply-To: <579245@nixpkgs.nixlore.dev>
References: <579245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579245#issuecomment-6529631110
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-579245-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-579245-to-staging-26.05
git switch --create backport-579245-to-staging-26.05
git cherry-pick -x 578e9193cfd401f317ed71ecf5306f300a9c6e2e
```
