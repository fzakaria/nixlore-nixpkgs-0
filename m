From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jwcrypto: 1.5.8 -> 1.6.1
Date: Wed, 28 Oct 2026 23:08:31 +0000
Message-ID: <579991.c6483056457@nixpkgs.nixlore.dev>
In-Reply-To: <579991@nixpkgs.nixlore.dev>
References: <579991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579991#issuecomment-6483056457
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579991-to-release-26.05 origin/release-26.05
cd .worktree/backport-579991-to-release-26.05
git switch --create backport-579991-to-release-26.05
git cherry-pick -x 12a866f1f1c67583ec9f3bcdbc0e0eb1196c6cf6 e23b691968112b81c027504972044b390dfde098
```
