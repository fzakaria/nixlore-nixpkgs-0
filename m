From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 6.0.5 -> 6.0.6
Date: Wed, 22 Apr 2026 19:36:17 +0000
Message-ID: <512372.c4299373320@nixpkgs.nixlore.dev>
In-Reply-To: <512372@nixpkgs.nixlore.dev>
References: <512372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512372#issuecomment-4299373320
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512372-to-release-25.11 origin/release-25.11
cd .worktree/backport-512372-to-release-25.11
git switch --create backport-512372-to-release-25.11
git cherry-pick -x e3e0fb8384c5765a93eb2788e8862f1119dd5575
```
