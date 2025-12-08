From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.31.13 -> 1.32.1
Date: Mon, 08 Dec 2025 05:08:01 +0000
Message-ID: <460424.c3624867136@nixpkgs.nixlore.dev>
In-Reply-To: <460424@nixpkgs.nixlore.dev>
References: <460424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460424#issuecomment-3624867136
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460424-to-release-25.05 origin/release-25.05
cd .worktree/backport-460424-to-release-25.05
git switch --create backport-460424-to-release-25.05
git cherry-pick -x 7d3a5405c3c511004c749a7da25c9d18b9b54816
```
