From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smartthings-local: 0.1.6 -> 0.1.8
Date: Tue, 18 Aug 2026 16:20:55 +0000
Message-ID: <553822.c5331035030@nixpkgs.nixlore.dev>
In-Reply-To: <553822@nixpkgs.nixlore.dev>
References: <553822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553822#issuecomment-5331035030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553822-to-release-26.05 origin/release-26.05
cd .worktree/backport-553822-to-release-26.05
git switch --create backport-553822-to-release-26.05
git cherry-pick -x 5c2646f1ab2808265fd94e3be5070b93429e6bc2
```
