From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: 8.3.0 -> 8.6.0
Date: Thu, 03 Sep 2026 02:06:58 +0000
Message-ID: <558803.c5519224692@nixpkgs.nixlore.dev>
In-Reply-To: <558803@nixpkgs.nixlore.dev>
References: <558803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558803#issuecomment-5519224692
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558803-to-release-26.05 origin/release-26.05
cd .worktree/backport-558803-to-release-26.05
git switch --create backport-558803-to-release-26.05
git cherry-pick -x c873509f25b7567f8c02fcc8adcdfe7c316ee1d5
```
