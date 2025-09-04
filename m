From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gns3Packages: eval and build
Date: Thu, 04 Sep 2025 12:28:53 +0000
Message-ID: <437194.c3253468222@nixpkgs.nixlore.dev>
In-Reply-To: <437194@nixpkgs.nixlore.dev>
References: <437194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437194#issuecomment-3253468222
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-437194-to-release-25.05 origin/release-25.05
cd .worktree/backport-437194-to-release-25.05
git switch --create backport-437194-to-release-25.05
git cherry-pick -x 1a0f0b6547ed3333b9dd717fc4578702b4d57d9c
```
