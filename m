From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 17.6.3 -> 17.6.4
Date: Wed, 23 Jul 2025 13:54:47 +0000
Message-ID: <427242.c3108741985@nixpkgs.nixlore.dev>
In-Reply-To: <427242@nixpkgs.nixlore.dev>
References: <427242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427242#issuecomment-3108741985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427242-to-release-25.05 origin/release-25.05
cd .worktree/backport-427242-to-release-25.05
git switch --create backport-427242-to-release-25.05
git cherry-pick -x dafc39e986e9bcf03ac72bf97dc3aeb3790c08c6
```
