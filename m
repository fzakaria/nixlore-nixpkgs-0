From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenv-cli: 9.0.0 -> 10.0.0
Date: Thu, 07 Aug 2025 16:21:48 +0000
Message-ID: <431776.c3164909485@nixpkgs.nixlore.dev>
In-Reply-To: <431776@nixpkgs.nixlore.dev>
References: <431776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431776#issuecomment-3164909485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431776-to-release-25.05 origin/release-25.05
cd .worktree/backport-431776-to-release-25.05
git switch --create backport-431776-to-release-25.05
git cherry-pick -x 77c5a1d6db8497751341a8b5caea59a6f8532c25
```
