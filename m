From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffnav: 0.8.2 -> 0.9.0, add matthiasbeyer as maintainer
Date: Sat, 07 Feb 2026 19:49:31 +0000
Message-ID: <488063.c3865184194@nixpkgs.nixlore.dev>
In-Reply-To: <488063@nixpkgs.nixlore.dev>
References: <488063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488063#issuecomment-3865184194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488063-to-release-25.11 origin/release-25.11
cd .worktree/backport-488063-to-release-25.11
git switch --create backport-488063-to-release-25.11
git cherry-pick -x 174998cfc77492d1ba82851660cdd04e6d0801af e470313999f19c02afc9f5924125447ffa1ea3b3
```
