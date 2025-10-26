From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binstall: 1.15.7 -> 1.15.9, fix CVE-2025-62518, add versionCheckHook
Date: Sun, 26 Oct 2025 15:13:09 +0000
Message-ID: <455310.c3448619846@nixpkgs.nixlore.dev>
In-Reply-To: <455310@nixpkgs.nixlore.dev>
References: <455310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455310#issuecomment-3448619846
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455310-to-release-25.05 origin/release-25.05
cd .worktree/backport-455310-to-release-25.05
git switch --create backport-455310-to-release-25.05
git cherry-pick -x 72a85b5e53dd19778145610cc54c23b51f3e2b67 b3c050b9c8de02a7e5e791081b4ee7e92450e264
```
