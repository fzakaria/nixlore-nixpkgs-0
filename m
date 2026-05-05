From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.38.2 -> 4.39
Date: Tue, 05 May 2026 22:16:40 +0000
Message-ID: <516882.c4383571078@nixpkgs.nixlore.dev>
In-Reply-To: <516882@nixpkgs.nixlore.dev>
References: <516882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516882#issuecomment-4383571078
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-516882-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-516882-to-staging-25.11
git switch --create backport-516882-to-staging-25.11
git cherry-pick -x 5b3df9d80eb15152f58e130d2a3567626376c33d
```
