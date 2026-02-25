From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.36.0 -> 1.36.1
Date: Wed, 25 Feb 2026 13:59:14 +0000
Message-ID: <487857.c3959440458@nixpkgs.nixlore.dev>
In-Reply-To: <487857@nixpkgs.nixlore.dev>
References: <487857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487857#issuecomment-3959440458
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487857-to-release-25.11 origin/release-25.11
cd .worktree/backport-487857-to-release-25.11
git switch --create backport-487857-to-release-25.11
git cherry-pick -x 5670313dd34e541df4d34f47d07022d1c55de032
```
