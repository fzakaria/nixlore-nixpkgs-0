From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Mon, 02 Nov 2026 10:26:46 +0000
Message-ID: <528612.c6574820302@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-6574820302
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528612-to-release-26.05 origin/release-26.05
cd .worktree/backport-528612-to-release-26.05
git switch --create backport-528612-to-release-26.05
git cherry-pick -x e41be00508dbf82678ac37b460795ac5a63b39e6 3939b1c0c0bcbee26e566d34f876a8098bc4b2d4
```
