From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser: 2.36.0 -> 2.40.1
Date: Fri, 18 Jul 2025 20:39:34 +0000
Message-ID: <425949.c3090660913@nixpkgs.nixlore.dev>
In-Reply-To: <425949@nixpkgs.nixlore.dev>
References: <425949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425949#issuecomment-3090660913
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-425949-to-release-25.05 origin/release-25.05
cd .worktree/backport-425949-to-release-25.05
git switch --create backport-425949-to-release-25.05
git cherry-pick -x 9152fde0322fcf9197dee61dea4bc80f257cfb22
```
