From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easycrypt: 2026.05 -> 2026.06
Date: Mon, 15 Jun 2026 05:08:18 +0000
Message-ID: <531160.c4704749064@nixpkgs.nixlore.dev>
In-Reply-To: <531160@nixpkgs.nixlore.dev>
References: <531160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531160#issuecomment-4704749064
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-531160-to-release-25.11 origin/release-25.11
cd .worktree/backport-531160-to-release-25.11
git switch --create backport-531160-to-release-25.11
git cherry-pick -x 537522bdd48f50d6a72ae348e11cbc67b3276259
```
