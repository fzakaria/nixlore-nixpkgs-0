From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.elpi: 3.4.5 -> 3.6.1
Date: Tue, 10 Mar 2026 10:59:45 +0000
Message-ID: <496861.c4030543444@nixpkgs.nixlore.dev>
In-Reply-To: <496861@nixpkgs.nixlore.dev>
References: <496861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496861#issuecomment-4030543444
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-496861-to-release-25.11 origin/release-25.11
cd .worktree/backport-496861-to-release-25.11
git switch --create backport-496861-to-release-25.11
git cherry-pick -x 44e8baad9f365f5fb855d7a76cba1c0a5e338e81
```
