From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii-data-importer: 1.9.0 -> 1.9.1
Date: Thu, 06 Nov 2025 08:53:28 +0000
Message-ID: <458963.c3495946888@nixpkgs.nixlore.dev>
In-Reply-To: <458963@nixpkgs.nixlore.dev>
References: <458963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458963#issuecomment-3495946888
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-458963-to-release-25.05 origin/release-25.05
cd .worktree/backport-458963-to-release-25.05
git switch --create backport-458963-to-release-25.05
git cherry-pick -x e2e50e6f28a7afbbd1a9c808a55df86803a1e823
```
