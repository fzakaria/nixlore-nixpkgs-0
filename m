From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizauth: fix systemd feature
Date: Tue, 16 Jun 2026 06:10:53 +0000
Message-ID: <531688.c4715522965@nixpkgs.nixlore.dev>
In-Reply-To: <531688@nixpkgs.nixlore.dev>
References: <531688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531688#issuecomment-4715522965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531688-to-release-26.05 origin/release-26.05
cd .worktree/backport-531688-to-release-26.05
git switch --create backport-531688-to-release-26.05
git cherry-pick -x 6eb837c54d707affba369d69e002fb6a5d9b6368 583024221d3a8e5f0648c0e834328b2836d2aed0
```
