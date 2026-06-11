From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fabric-ai: 1.4.453 -> 1.4.455
Date: Thu, 11 Jun 2026 13:52:16 +0000
Message-ID: <530482.c4681289278@nixpkgs.nixlore.dev>
In-Reply-To: <530482@nixpkgs.nixlore.dev>
References: <530482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530482#issuecomment-4681289278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530482-to-release-26.05 origin/release-26.05
cd .worktree/backport-530482-to-release-26.05
git switch --create backport-530482-to-release-26.05
git cherry-pick -x 29f16d06c4c73d9a4c0cccacdf41db854fddb034
```
