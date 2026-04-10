From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: add VZstless as maintainer
Date: Fri, 10 Apr 2026 02:44:11 +0000
Message-ID: <508159.c4219697694@nixpkgs.nixlore.dev>
In-Reply-To: <508159@nixpkgs.nixlore.dev>
References: <508159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508159#issuecomment-4219697694
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-508159-to-release-25.11 origin/release-25.11
cd .worktree/backport-508159-to-release-25.11
git switch --create backport-508159-to-release-25.11
git cherry-pick -x cf7ad36410ab9bba1442037659508e1fdaf5336c
```
