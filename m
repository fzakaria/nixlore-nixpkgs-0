From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.project-nix-store: 0.11.0 -> 0.12.0
Date: Tue, 22 Sep 2026 19:54:14 +0000
Message-ID: <564808.c5783071890@nixpkgs.nixlore.dev>
In-Reply-To: <564808@nixpkgs.nixlore.dev>
References: <564808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564808#issuecomment-5783071890
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564808-to-release-26.05 origin/release-26.05
cd .worktree/backport-564808-to-release-26.05
git switch --create backport-564808-to-release-26.05
git cherry-pick -x 41f9a37623e24f4af87993a4f9f8e8f8b35bf242
```
