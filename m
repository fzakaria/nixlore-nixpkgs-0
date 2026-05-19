From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscreen: 1.3.0 -> 1.4.0
Date: Tue, 19 May 2026 07:24:15 +0000
Message-ID: <520316.c4485375963@nixpkgs.nixlore.dev>
In-Reply-To: <520316@nixpkgs.nixlore.dev>
References: <520316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520316#issuecomment-4485375963
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-520316-to-release-25.11 origin/release-25.11
cd .worktree/backport-520316-to-release-25.11
git switch --create backport-520316-to-release-25.11
git cherry-pick -x e3f84c87869855bf2776309a7bd73558eb7cafc0
```
