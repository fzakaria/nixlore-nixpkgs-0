From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-demo: 2.0.66 -> 2.0.69
Date: Sat, 04 Oct 2025 12:52:00 +0000
Message-ID: <448113.c3368199412@nixpkgs.nixlore.dev>
In-Reply-To: <448113@nixpkgs.nixlore.dev>
References: <448113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448113#issuecomment-3368199412
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448113-to-release-25.05 origin/release-25.05
cd .worktree/backport-448113-to-release-25.05
git switch --create backport-448113-to-release-25.05
git cherry-pick -x 95710371de0f9819a1e59d0cac4d0184c64e058b
```
