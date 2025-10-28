From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "First-class GitHub team reviews"
Date: Tue, 28 Oct 2025 07:48:43 +0000
Message-ID: <456391.c3455036141@nixpkgs.nixlore.dev>
In-Reply-To: <456391@nixpkgs.nixlore.dev>
References: <456391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456391#issuecomment-3455036141
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456391-to-release-25.05 origin/release-25.05
cd .worktree/backport-456391-to-release-25.05
git switch --create backport-456391-to-release-25.05
git cherry-pick -x b5af85e10edeff23719eb3b05e259be7cfb97cb6
```
