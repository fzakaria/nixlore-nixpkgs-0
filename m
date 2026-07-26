From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.*: oss: mark as insecure; others: 2026.1.* -> 2026.2.0.*
Date: Sun, 26 Jul 2026 16:36:20 +0000
Message-ID: <545759.c5084389824@nixpkgs.nixlore.dev>
In-Reply-To: <545759@nixpkgs.nixlore.dev>
References: <545759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545759#issuecomment-5084389824
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-545759-to-release-26.05 origin/release-26.05
cd .worktree/backport-545759-to-release-26.05
git switch --create backport-545759-to-release-26.05
git cherry-pick -x 6466a6cb43549672d4ff41b0c041b24897f357ff d38e056c5282c4b6d0709360197ed5656883b2ff 03631f803df578002d3a98b1b18800b9e3d9d3c8
```
