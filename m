From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 12.6.3 -> 12.6.4
Date: Sun, 08 Feb 2026 19:20:50 +0000
Message-ID: <488391.c3868029269@nixpkgs.nixlore.dev>
In-Reply-To: <488391@nixpkgs.nixlore.dev>
References: <488391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488391#issuecomment-3868029269
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488391-to-release-25.11 origin/release-25.11
cd .worktree/backport-488391-to-release-25.11
git switch --create backport-488391-to-release-25.11
git cherry-pick -x e9255f7bbc6c81178e3a78717853e48d6cf429d2
```
