From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: 11.0.13 -> 11.0.14
Date: Tue, 11 Nov 2025 18:06:32 +0000
Message-ID: <460689.c3518157803@nixpkgs.nixlore.dev>
In-Reply-To: <460689@nixpkgs.nixlore.dev>
References: <460689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460689#issuecomment-3518157803
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460689-to-release-25.05 origin/release-25.05
cd .worktree/backport-460689-to-release-25.05
git switch --create backport-460689-to-release-25.05
git cherry-pick -x e48e31643ca3b0ff31910aa0350d5de7526bf7f7
```
