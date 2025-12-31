From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.schedula: 1.5.71 -> 1.5.72
Date: Wed, 31 Dec 2025 11:19:38 +0000
Message-ID: <475021.c3702009841@nixpkgs.nixlore.dev>
In-Reply-To: <475021@nixpkgs.nixlore.dev>
References: <475021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475021#issuecomment-3702009841
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475021-to-release-25.11 origin/release-25.11
cd .worktree/backport-475021-to-release-25.11
git switch --create backport-475021-to-release-25.11
git cherry-pick -x b131fd1c0b66cd62f955ae5efbbf4a0fd5a8107f
```
