From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyjwt: 2.11.0 -> 2.12.1
Date: Fri, 20 Mar 2026 16:32:32 +0000
Message-ID: <501128.c4099427411@nixpkgs.nixlore.dev>
In-Reply-To: <501128@nixpkgs.nixlore.dev>
References: <501128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501128#issuecomment-4099427411
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-501128-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-501128-to-staging-25.11
git switch --create backport-501128-to-staging-25.11
git cherry-pick -x 299461e29d144fa50ce50108c096c869f228ed9d
```
