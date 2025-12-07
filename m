From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.102.2 -> 1.103
Date: Sun, 07 Dec 2025 14:22:36 +0000
Message-ID: <467881.c3622209359@nixpkgs.nixlore.dev>
In-Reply-To: <467881@nixpkgs.nixlore.dev>
References: <467881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467881#issuecomment-3622209359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-467881-to-release-25.05 origin/release-25.05
cd .worktree/backport-467881-to-release-25.05
git switch --create backport-467881-to-release-25.05
git cherry-pick -x 961aea88b7e77b3abd90333ca901cdeb3c5e7947
```
