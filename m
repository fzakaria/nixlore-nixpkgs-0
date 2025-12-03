From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] progress-tracker: 1.7.1 -> 1.7.2
Date: Wed, 03 Dec 2025 08:15:40 +0000
Message-ID: <465732.c3605597560@nixpkgs.nixlore.dev>
In-Reply-To: <465732@nixpkgs.nixlore.dev>
References: <465732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465732#issuecomment-3605597560
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-465732-to-release-25.11 origin/release-25.11
cd .worktree/backport-465732-to-release-25.11
git switch --create backport-465732-to-release-25.11
git cherry-pick -x 1e034c82a739f38ee0907e188d3b9cc2f781b9c7
```
