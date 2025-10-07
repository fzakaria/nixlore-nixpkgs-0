From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.144.1 -> 2.0.0
Date: Tue, 07 Oct 2025 19:04:37 +0000
Message-ID: <447842.c3378327618@nixpkgs.nixlore.dev>
In-Reply-To: <447842@nixpkgs.nixlore.dev>
References: <447842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447842#issuecomment-3378327618
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447842-to-release-25.05 origin/release-25.05
cd .worktree/backport-447842-to-release-25.05
git switch --create backport-447842-to-release-25.05
git cherry-pick -x 64b1940f723f3720e9bfc223731fae9d84fc0fae
```
