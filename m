From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.12.2.1565 -> 1.12.3.1577
Date: Fri, 24 Oct 2025 02:55:04 +0000
Message-ID: <446672.c3440627715@nixpkgs.nixlore.dev>
In-Reply-To: <446672@nixpkgs.nixlore.dev>
References: <446672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446672#issuecomment-3440627715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-446672-to-release-25.05 origin/release-25.05
cd .worktree/backport-446672-to-release-25.05
git switch --create backport-446672-to-release-25.05
git cherry-pick -x cc7fa78411e2797cde7642c8f56586f05d9cd842
```
