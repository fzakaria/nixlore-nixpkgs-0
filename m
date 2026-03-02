From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nh-unwrapped: 4.2.0 -> 4.3.0
Date: Mon, 02 Mar 2026 11:44:47 +0000
Message-ID: <494893.c3983873673@nixpkgs.nixlore.dev>
In-Reply-To: <494893@nixpkgs.nixlore.dev>
References: <494893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494893#issuecomment-3983873673
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494893-to-release-25.11 origin/release-25.11
cd .worktree/backport-494893-to-release-25.11
git switch --create backport-494893-to-release-25.11
git cherry-pick -x 309ec5a5926ae5152cd1981729882fd3fdbbc033 5c4ad89495209e8ffef459ce2fc23827bb3df412 d3ac52a8761bc0efa5dcef50697678bb634abbf2
```
