From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libheif: 1.21.2 -> 1.22.2
Date: Fri, 29 May 2026 15:33:04 +0000
Message-ID: <522835.c4577014030@nixpkgs.nixlore.dev>
In-Reply-To: <522835@nixpkgs.nixlore.dev>
References: <522835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522835#issuecomment-4577014030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-522835-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-522835-to-staging-25.11
git switch --create backport-522835-to-staging-25.11
git cherry-pick -x fd4f3737156ff8f2aa524f07771581c3b29ca103 37ff020c2fefcccc4a354c0f8a193da9b700aea0
```
