From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2rayn: add andrewzah as maintainer
Date: Mon, 20 Jul 2026 18:06:19 +0000
Message-ID: <543406.c5025541217@nixpkgs.nixlore.dev>
In-Reply-To: <543406@nixpkgs.nixlore.dev>
References: <543406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543406#issuecomment-5025541217
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543406-to-release-26.05 origin/release-26.05
cd .worktree/backport-543406-to-release-26.05
git switch --create backport-543406-to-release-26.05
git cherry-pick -x 0b039838a8bb8082f9b1b4be57fb3188dd489e52
```
