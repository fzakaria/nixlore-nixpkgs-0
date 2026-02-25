From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: 6.11.1 -> 6.12.0
Date: Wed, 25 Feb 2026 06:50:35 +0000
Message-ID: <492972.c3957215024@nixpkgs.nixlore.dev>
In-Reply-To: <492972@nixpkgs.nixlore.dev>
References: <492972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492972#issuecomment-3957215024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492972-to-release-25.11 origin/release-25.11
cd .worktree/backport-492972-to-release-25.11
git switch --create backport-492972-to-release-25.11
git cherry-pick -x 0e7514dea00ca0e1966efd64a9b30a096b6eb1c8
```
