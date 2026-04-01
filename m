From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.23.15 -> 0.24.0
Date: Wed, 01 Apr 2026 12:33:44 +0000
Message-ID: <505648.c4169783784@nixpkgs.nixlore.dev>
In-Reply-To: <505648@nixpkgs.nixlore.dev>
References: <505648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505648#issuecomment-4169783784
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505648-to-release-25.11 origin/release-25.11
cd .worktree/backport-505648-to-release-25.11
git switch --create backport-505648-to-release-25.11
git cherry-pick -x 208a7d472039e701c44ad0f462210ed74df3093f
```
