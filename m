From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: 0.27.3 -> 0.27.4
Date: Mon, 24 Aug 2026 06:05:20 +0000
Message-ID: <555367.c5391333223@nixpkgs.nixlore.dev>
In-Reply-To: <555367@nixpkgs.nixlore.dev>
References: <555367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555367#issuecomment-5391333223
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555367-to-release-26.05 origin/release-26.05
cd .worktree/backport-555367-to-release-26.05
git switch --create backport-555367-to-release-26.05
git cherry-pick -x b2b353b3a5c6a0e2f06d1adab955cce2b80c2c44
```
