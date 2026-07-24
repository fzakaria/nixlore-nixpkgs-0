From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talhelper: 3.1.13 -> 3.1.14
Date: Fri, 24 Jul 2026 10:04:13 +0000
Message-ID: <544537.c5068589883@nixpkgs.nixlore.dev>
In-Reply-To: <544537@nixpkgs.nixlore.dev>
References: <544537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544537#issuecomment-5068589883
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-544537-to-release-26.05 origin/release-26.05
cd .worktree/backport-544537-to-release-26.05
git switch --create backport-544537-to-release-26.05
git cherry-pick -x b8cda9db08613d6f81d2ecb706c038a6bb88ad37
```
