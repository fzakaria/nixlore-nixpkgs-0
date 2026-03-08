From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 12.1.6 -> 12.1.7
Date: Sun, 08 Mar 2026 13:53:37 +0000
Message-ID: <497835.c4019094121@nixpkgs.nixlore.dev>
In-Reply-To: <497835@nixpkgs.nixlore.dev>
References: <497835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497835#issuecomment-4019094121
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497835-to-release-25.11 origin/release-25.11
cd .worktree/backport-497835-to-release-25.11
git switch --create backport-497835-to-release-25.11
git cherry-pick -x 40f4e7f1eb2e861c320721f1b638b6e42abeab4d
```
