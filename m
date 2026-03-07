From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forge-mtg: 2.0.10 -> 2.0.11
Date: Sat, 07 Mar 2026 14:54:53 +0000
Message-ID: <497456.c4016651881@nixpkgs.nixlore.dev>
In-Reply-To: <497456@nixpkgs.nixlore.dev>
References: <497456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497456#issuecomment-4016651881
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497456-to-release-25.11 origin/release-25.11
cd .worktree/backport-497456-to-release-25.11
git switch --create backport-497456-to-release-25.11
git cherry-pick -x 53d2379d309ae9d35c8dac8bc3e41ba2318502d5
```
