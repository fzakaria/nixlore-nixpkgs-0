From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.4 -> 2025.12.5
Date: Mon, 25 May 2026 10:07:20 +0000
Message-ID: <523691.c4533396226@nixpkgs.nixlore.dev>
In-Reply-To: <523691@nixpkgs.nixlore.dev>
References: <523691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523691#issuecomment-4533396226
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-523691-to-release-25.11 origin/release-25.11
cd .worktree/backport-523691-to-release-25.11
git switch --create backport-523691-to-release-25.11
git cherry-pick -x 37249a0a29082516dd32312067e0be1cb59d04df
```
