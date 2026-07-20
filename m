From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: 8.2.0 -> 8.2.2
Date: Mon, 20 Jul 2026 02:22:48 +0000
Message-ID: <542953.c5018209892@nixpkgs.nixlore.dev>
In-Reply-To: <542953@nixpkgs.nixlore.dev>
References: <542953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542953#issuecomment-5018209892
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542953-to-release-26.05 origin/release-26.05
cd .worktree/backport-542953-to-release-26.05
git switch --create backport-542953-to-release-26.05
git cherry-pick -x 55f82a3cd9c0e59aa71e17a205e90dfafbe98093
```
