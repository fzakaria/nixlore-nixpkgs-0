From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdjson: 4.6.0 -> 4.6.4
Date: Sun, 24 May 2026 18:09:03 +0000
Message-ID: <509080.c4529568816@nixpkgs.nixlore.dev>
In-Reply-To: <509080@nixpkgs.nixlore.dev>
References: <509080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509080#issuecomment-4529568816
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-509080-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-509080-to-staging-25.11
git switch --create backport-509080-to-staging-25.11
git cherry-pick -x 3803be5263c98b9e52d0e6f791272137f5e1e193
```
