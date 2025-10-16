From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.7 -> 1.31.8
Date: Thu, 16 Oct 2025 17:04:00 +0000
Message-ID: <452314.c3411812436@nixpkgs.nixlore.dev>
In-Reply-To: <452314@nixpkgs.nixlore.dev>
References: <452314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452314#issuecomment-3411812436
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452314-to-release-25.05 origin/release-25.05
cd .worktree/backport-452314-to-release-25.05
git switch --create backport-452314-to-release-25.05
git cherry-pick -x 3f4171b8b38d716ae3a20ee12083f04c12bbb1fa 425791033b036b343fab074165be59fa677b13a4 4c6e1894f5c419a412d59ec3ea39d42d8e0675b8 80776b6dc9d0259e81a3cfded28afaf1d84ce292
```
