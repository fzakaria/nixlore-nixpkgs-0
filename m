From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hedgedoc: fix configureNginx, set path per default, adjust nginx group
Date: Sat, 11 Oct 2025 18:05:06 +0000
Message-ID: <450350.c3393554955@nixpkgs.nixlore.dev>
In-Reply-To: <450350@nixpkgs.nixlore.dev>
References: <450350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450350#issuecomment-3393554955
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-450350-to-release-25.05 origin/release-25.05
cd .worktree/backport-450350-to-release-25.05
git switch --create backport-450350-to-release-25.05
git cherry-pick -x 6ed6d97fc448f05eb806970d3caa92d8e53d8f52
```
