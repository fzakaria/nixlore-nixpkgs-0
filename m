From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi: 6.12.34-stable_20250702 -> 6.12.47-stable_20250916
Date: Mon, 06 Oct 2025 11:59:20 +0000
Message-ID: <448607.c3371287565@nixpkgs.nixlore.dev>
In-Reply-To: <448607@nixpkgs.nixlore.dev>
References: <448607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448607#issuecomment-3371287565
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448607-to-release-25.05 origin/release-25.05
cd .worktree/backport-448607-to-release-25.05
git switch --create backport-448607-to-release-25.05
git cherry-pick -x a9e5515c9ec9ae2e070ff3d8aae28ac6cee8c37f
```
