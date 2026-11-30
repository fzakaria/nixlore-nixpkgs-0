From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.13.1 -> 26.14.0
Date: Mon, 30 Nov 2026 23:38:39 +0000
Message-ID: <595839.c7295362596@nixpkgs.nixlore.dev>
In-Reply-To: <595839@nixpkgs.nixlore.dev>
References: <595839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595839#issuecomment-7295362596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-595839-to-release-26.05 origin/release-26.05
cd .worktree/backport-595839-to-release-26.05
git switch --create backport-595839-to-release-26.05
git cherry-pick -x 4d7a7bffffe7f5d463c94cecfdf3924d71ab3172
```
