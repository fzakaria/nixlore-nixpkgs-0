From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] build(deps): bump actions/download-artifact from 6.0.0 to 7.0.0
Date: Tue, 16 Dec 2025 18:22:01 +0000
Message-ID: <471421.c3661838211@nixpkgs.nixlore.dev>
In-Reply-To: <471421@nixpkgs.nixlore.dev>
References: <471421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471421#issuecomment-3661838211
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471421-to-release-25.11 origin/release-25.11
cd .worktree/backport-471421-to-release-25.11
git switch --create backport-471421-to-release-25.11
git cherry-pick -x fcdeb23374b97491d68485efd00a9177160b03ae
```
