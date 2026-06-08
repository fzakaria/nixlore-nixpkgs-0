From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmapi: 0.0.32 -> 0.0.34
Date: Mon, 08 Jun 2026 10:46:21 +0000
Message-ID: <515009.c4648073649@nixpkgs.nixlore.dev>
In-Reply-To: <515009@nixpkgs.nixlore.dev>
References: <515009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515009#issuecomment-4648073649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515009-to-release-25.11 origin/release-25.11
cd .worktree/backport-515009-to-release-25.11
git switch --create backport-515009-to-release-25.11
git cherry-pick -x b020b942abb0a4d655a96dcea2ee7944baf42a4b
```
