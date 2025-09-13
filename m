From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarasa-gothic: 1.0.31 -> 1.0.32
Date: Sat, 13 Sep 2025 13:43:46 +0000
Message-ID: <426810.c3288379350@nixpkgs.nixlore.dev>
In-Reply-To: <426810@nixpkgs.nixlore.dev>
References: <426810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426810#issuecomment-3288379350
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426810-to-release-25.05 origin/release-25.05
cd .worktree/backport-426810-to-release-25.05
git switch --create backport-426810-to-release-25.05
git cherry-pick -x a4fba03f32d51a702b53a57e4e15f00582aa8a10
```
