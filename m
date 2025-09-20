From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Re-add possibility for overrides
Date: Sat, 20 Sep 2025 13:14:17 +0000
Message-ID: <444580.c3314963280@nixpkgs.nixlore.dev>
In-Reply-To: <444580@nixpkgs.nixlore.dev>
References: <444580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444580#issuecomment-3314963280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444580-to-release-25.05 origin/release-25.05
cd .worktree/backport-444580-to-release-25.05
git switch --create backport-444580-to-release-25.05
git cherry-pick -x ec923b65ee39a1a7d599a903edab305784a5925b
```
