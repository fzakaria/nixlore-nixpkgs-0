From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 1.21.4 -> 1.21.5
Date: Tue, 23 Sep 2025 15:38:43 +0000
Message-ID: <445535.c3324559380@nixpkgs.nixlore.dev>
In-Reply-To: <445535@nixpkgs.nixlore.dev>
References: <445535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445535#issuecomment-3324559380
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445535-to-release-25.05 origin/release-25.05
cd .worktree/backport-445535-to-release-25.05
git switch --create backport-445535-to-release-25.05
git cherry-pick -x 5ccbd8efd7a22c108dbc785c6c0aced28e40eab4 f59e6d5c01c7633ec6635338f64d42478ae28a5f
```
