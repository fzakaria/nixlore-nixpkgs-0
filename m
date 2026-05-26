From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.twisted: 25.5.0 -> 26.4.0
Date: Tue, 26 May 2026 16:43:44 +0000
Message-ID: <523727.c4546354736@nixpkgs.nixlore.dev>
In-Reply-To: <523727@nixpkgs.nixlore.dev>
References: <523727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523727#issuecomment-4546354736
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-523727-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-523727-to-staging-25.11
git switch --create backport-523727-to-staging-25.11
git cherry-pick -x 9305bbec01cdd5c5b08f076b0fe136b267596786 3c5b8bbdbaea8e109f0194917257d9cfbc75aff3
```
