From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokuwiki: 2026-07-14b -> 2026-07-14c
Date: Wed, 02 Sep 2026 23:05:05 +0000
Message-ID: <559292.c5517645397@nixpkgs.nixlore.dev>
In-Reply-To: <559292@nixpkgs.nixlore.dev>
References: <559292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559292#issuecomment-5517645397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-559292-to-release-26.05 origin/release-26.05
cd .worktree/backport-559292-to-release-26.05
git switch --create backport-559292-to-release-26.05
git cherry-pick -x eb02530ac93905716982b33571637deeff8c0d85
```
