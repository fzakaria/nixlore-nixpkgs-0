From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odoo18: switch to pypdf
Date: Wed, 08 Apr 2026 10:39:50 +0000
Message-ID: <507834.c4205644664@nixpkgs.nixlore.dev>
In-Reply-To: <507834@nixpkgs.nixlore.dev>
References: <507834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507834#issuecomment-4205644664
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507834-to-release-25.11 origin/release-25.11
cd .worktree/backport-507834-to-release-25.11
git switch --create backport-507834-to-release-25.11
git cherry-pick -x 24c6ca86187114ffbb9ccc1327b0592fb48ccdf7
```
