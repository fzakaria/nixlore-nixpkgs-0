From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 12.4.0 -> 12.6.0
Date: Tue, 11 Aug 2026 08:29:22 +0000
Message-ID: <551141.c5250814235@nixpkgs.nixlore.dev>
In-Reply-To: <551141@nixpkgs.nixlore.dev>
References: <551141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551141#issuecomment-5250814235
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551141-to-release-26.05 origin/release-26.05
cd .worktree/backport-551141-to-release-26.05
git switch --create backport-551141-to-release-26.05
git cherry-pick -x 041b4bbdb7d49ddc27ae48cbd790847c8a526f59
```
