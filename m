From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smpclient: set `__darwinAllowLocalNetworking` to true
Date: Mon, 08 Jun 2026 23:59:26 +0000
Message-ID: <529437.c4654635016@nixpkgs.nixlore.dev>
In-Reply-To: <529437@nixpkgs.nixlore.dev>
References: <529437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529437#issuecomment-4654635016
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529437-to-release-25.11 origin/release-25.11
cd .worktree/backport-529437-to-release-25.11
git switch --create backport-529437-to-release-25.11
git cherry-pick -x d3675a90ee34de04a84efb3ab1c6070a1252403e
```
