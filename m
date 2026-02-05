From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temporal: 1.29.2 -> 1.29.3
Date: Thu, 05 Feb 2026 07:30:56 +0000
Message-ID: <487013.c3851540977@nixpkgs.nixlore.dev>
In-Reply-To: <487013@nixpkgs.nixlore.dev>
References: <487013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487013#issuecomment-3851540977
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487013-to-release-25.11 origin/release-25.11
cd .worktree/backport-487013-to-release-25.11
git switch --create backport-487013-to-release-25.11
git cherry-pick -x 8e5a419f6678a162ae4ac418ebb0ab285384858f
```
