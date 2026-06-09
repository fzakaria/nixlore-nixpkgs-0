From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin{,-web}: 10.11.10 -> 10.11.11
Date: Tue, 09 Jun 2026 07:54:41 +0000
Message-ID: <529432.c4657477035@nixpkgs.nixlore.dev>
In-Reply-To: <529432@nixpkgs.nixlore.dev>
References: <529432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529432#issuecomment-4657477035
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529432-to-release-25.11 origin/release-25.11
cd .worktree/backport-529432-to-release-25.11
git switch --create backport-529432-to-release-25.11
git cherry-pick -x 9a65460a903916dd3a970e843fa8065e13356f14
```
