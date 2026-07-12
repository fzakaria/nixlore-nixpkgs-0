From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anda: 0.7.0 -> 0.7.1
Date: Sun, 12 Jul 2026 07:48:44 +0000
Message-ID: <532129.c4950425969@nixpkgs.nixlore.dev>
In-Reply-To: <532129@nixpkgs.nixlore.dev>
References: <532129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532129#issuecomment-4950425969
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532129-to-release-26.05 origin/release-26.05
cd .worktree/backport-532129-to-release-26.05
git switch --create backport-532129-to-release-26.05
git cherry-pick -x 1dc640aa8ea8282882b8678254fc9d2606028e54
```
