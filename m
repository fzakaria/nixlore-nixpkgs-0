From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.5.2 -> 0.5.3
Date: Sun, 28 Sep 2025 16:27:29 +0000
Message-ID: <446478.c3343853564@nixpkgs.nixlore.dev>
In-Reply-To: <446478@nixpkgs.nixlore.dev>
References: <446478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446478#issuecomment-3343853564
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446478-to-release-25.05 origin/release-25.05
cd .worktree/backport-446478-to-release-25.05
git switch --create backport-446478-to-release-25.05
git cherry-pick -x cf8f4b1938ea096751953b35306bcacfe3cb51f0
```
