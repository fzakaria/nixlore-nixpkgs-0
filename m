From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cedar: 4.5.1 -> 4.11.0
Date: Sun, 28 Jun 2026 13:34:19 +0000
Message-ID: <527577.c4826257633@nixpkgs.nixlore.dev>
In-Reply-To: <527577@nixpkgs.nixlore.dev>
References: <527577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527577#issuecomment-4826257633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-527577-to-release-25.11 origin/release-25.11
cd .worktree/backport-527577-to-release-25.11
git switch --create backport-527577-to-release-25.11
git cherry-pick -x 2f7a6648414e95fb74834376f1a259181ac9571c
```
