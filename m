From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.labltk: add version 8.06.16 for OCaml 5.4
Date: Fri, 20 Mar 2026 07:27:39 +0000
Message-ID: <501113.c4096237463@nixpkgs.nixlore.dev>
In-Reply-To: <501113@nixpkgs.nixlore.dev>
References: <501113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501113#issuecomment-4096237463
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501113-to-release-25.11 origin/release-25.11
cd .worktree/backport-501113-to-release-25.11
git switch --create backport-501113-to-release-25.11
git cherry-pick -x 373d2673d82c10ab665eec4135f1bbae671556a6
```
