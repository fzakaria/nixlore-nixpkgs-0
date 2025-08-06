From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Wed, 06 Aug 2025 08:04:41 +0000
Message-ID: <428595.c3158008307@nixpkgs.nixlore.dev>
In-Reply-To: <428595@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#issuecomment-3158008307
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428595-to-release-25.05 origin/release-25.05
cd .worktree/backport-428595-to-release-25.05
git switch --create backport-428595-to-release-25.05
git cherry-pick -x 2973d1d5675b1fcd3bcefa9660d5b86856580c77 6734b696a580142679b7ff958453bba4ab887837
```
