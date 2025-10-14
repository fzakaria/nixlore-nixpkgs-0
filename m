From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook: 25.10.7 -> 25.10.13
Date: Tue, 14 Oct 2025 02:33:46 +0000
Message-ID: <451790.c3399889803@nixpkgs.nixlore.dev>
In-Reply-To: <451790@nixpkgs.nixlore.dev>
References: <451790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451790#issuecomment-3399889803
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451790-to-release-25.05 origin/release-25.05
cd .worktree/backport-451790-to-release-25.05
git switch --create backport-451790-to-release-25.05
git cherry-pick -x f57b0ded50455ac3735dc3a2e79aeddfcd5aed00
```
