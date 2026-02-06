From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: Make `base.nix` and `package.nix` not know about `wineRelease`
Date: Fri, 06 Feb 2026 15:42:47 +0000
Message-ID: <487421.c3861122649@nixpkgs.nixlore.dev>
In-Reply-To: <487421@nixpkgs.nixlore.dev>
References: <487421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487421#issuecomment-3861122649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487421-to-release-25.11 origin/release-25.11
cd .worktree/backport-487421-to-release-25.11
git switch --create backport-487421-to-release-25.11
git cherry-pick -x 85ed8a0cf115b583896e792d6a624e28e4d1c13e 1fe346227689ffe4f10789f857e0c4c1ec9a7272
```
