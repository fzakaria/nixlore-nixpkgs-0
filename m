From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,chromedriver: 140.0.7339.207 -> 141.0.7390.54
Date: Wed, 01 Oct 2025 18:10:07 +0000
Message-ID: <447766.c3357513974@nixpkgs.nixlore.dev>
In-Reply-To: <447766@nixpkgs.nixlore.dev>
References: <447766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447766#issuecomment-3357513974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447766-to-release-25.05 origin/release-25.05
cd .worktree/backport-447766-to-release-25.05
git switch --create backport-447766-to-release-25.05
git cherry-pick -x 713691f9ea04cbe760e589c99531244fbc393749 658df016886973832d928b9e3a78227025ba595d d394ed871017f99b0edd1f1e9ba54f5a7e9bb28d
```
