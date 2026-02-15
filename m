From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expr: 1.17.7 -> 1.17.8, adopt
Date: Sun, 15 Feb 2026 16:47:34 +0000
Message-ID: <490419.c3904795693@nixpkgs.nixlore.dev>
In-Reply-To: <490419@nixpkgs.nixlore.dev>
References: <490419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490419#issuecomment-3904795693
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490419-to-release-25.11 origin/release-25.11
cd .worktree/backport-490419-to-release-25.11
git switch --create backport-490419-to-release-25.11
git cherry-pick -x b791579b2b88cb91d9affa29a94d300641b84a1b ffd30ea893c9892b75229415dd5519e09eda60da
```
