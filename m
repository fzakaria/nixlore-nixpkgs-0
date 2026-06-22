From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: mark as working on kernel 7.1
Date: Mon, 22 Jun 2026 07:44:50 +0000
Message-ID: <531909.c4766020293@nixpkgs.nixlore.dev>
In-Reply-To: <531909@nixpkgs.nixlore.dev>
References: <531909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531909#issuecomment-4766020293
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531909-to-release-26.05 origin/release-26.05
cd .worktree/backport-531909-to-release-26.05
git switch --create backport-531909-to-release-26.05
git cherry-pick -x b0c8003671a05e45f0d7e5cda8b11c4cf0d8f07b
```
