From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: 0.3.1 -> 0.6.1
Date: Mon, 02 Feb 2026 23:59:45 +0000
Message-ID: <486187.c3837909979@nixpkgs.nixlore.dev>
In-Reply-To: <486187@nixpkgs.nixlore.dev>
References: <486187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486187#issuecomment-3837909979
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486187-to-release-25.11 origin/release-25.11
cd .worktree/backport-486187-to-release-25.11
git switch --create backport-486187-to-release-25.11
git cherry-pick -x 0d608ae588eb9ad178d28cb2985489c7393dd1cd
```
