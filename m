From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librenms: 25.9.1 -> 25.10.0
Date: Tue, 28 Oct 2025 01:10:35 +0000
Message-ID: <456011.c3453995488@nixpkgs.nixlore.dev>
In-Reply-To: <456011@nixpkgs.nixlore.dev>
References: <456011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456011#issuecomment-3453995488
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456011-to-release-25.05 origin/release-25.05
cd .worktree/backport-456011-to-release-25.05
git switch --create backport-456011-to-release-25.05
git cherry-pick -x cee451b649168abddd9ca03cf626be465badcece
```
