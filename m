From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabularis: 0.29.0 -> 0.30.0
Date: Sat, 31 Oct 2026 11:37:09 +0000
Message-ID: <581288.c6542862688@nixpkgs.nixlore.dev>
In-Reply-To: <581288@nixpkgs.nixlore.dev>
References: <581288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581288#issuecomment-6542862688
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581288-to-release-26.05 origin/release-26.05
cd .worktree/backport-581288-to-release-26.05
git switch --create backport-581288-to-release-26.05
git cherry-pick -x b05f1e4bbf9d05e732ddd855cbfee2f41e075952
```
