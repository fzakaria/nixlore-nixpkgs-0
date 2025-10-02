From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda.withPackages: add libraryFile to passthru
Date: Thu, 02 Oct 2025 09:18:27 +0000
Message-ID: <447924.c3360075358@nixpkgs.nixlore.dev>
In-Reply-To: <447924@nixpkgs.nixlore.dev>
References: <447924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447924#issuecomment-3360075358
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447924-to-release-25.05 origin/release-25.05
cd .worktree/backport-447924-to-release-25.05
git switch --create backport-447924-to-release-25.05
git cherry-pick -x 1df3c7cb48b52d2ef7a2e92827d609ff92a429a8
```
