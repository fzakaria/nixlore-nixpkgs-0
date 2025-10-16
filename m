From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: 0.7.4 -> 0.7.5
Date: Thu, 16 Oct 2025 02:58:19 +0000
Message-ID: <451193.c3408979236@nixpkgs.nixlore.dev>
In-Reply-To: <451193@nixpkgs.nixlore.dev>
References: <451193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451193#issuecomment-3408979236
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451193-to-release-25.05 origin/release-25.05
cd .worktree/backport-451193-to-release-25.05
git switch --create backport-451193-to-release-25.05
git cherry-pick -x 3bc930de7e8edcec257e6042a0a894c2f2313ddc
```
