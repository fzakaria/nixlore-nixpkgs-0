From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: 2.6.3 -> 2.7.0
Date: Tue, 26 May 2026 16:45:33 +0000
Message-ID: <523660.c4546375912@nixpkgs.nixlore.dev>
In-Reply-To: <523660@nixpkgs.nixlore.dev>
References: <523660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523660#issuecomment-4546375912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-523660-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-523660-to-staging-25.11
git switch --create backport-523660-to-staging-25.11
git cherry-pick -x 5f3abe53c32f4bf6aa20e4bfa582566d21d5e085 b353c0a0f82604f8d0ae661c268594011039606c
```
