From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.35.4 -> 1.35.6
Date: Mon, 13 Apr 2026 11:09:07 +0000
Message-ID: <509439.c4235910059@nixpkgs.nixlore.dev>
In-Reply-To: <509439@nixpkgs.nixlore.dev>
References: <509439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509439#issuecomment-4235910059
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-509439-to-release-25.11 origin/release-25.11
cd .worktree/backport-509439-to-release-25.11
git switch --create backport-509439-to-release-25.11
git cherry-pick -x f21739e2f9925d0c023238a6619e98a821aa3aae
```
