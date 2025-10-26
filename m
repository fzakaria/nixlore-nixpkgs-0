From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: fix
Date: Sun, 26 Oct 2025 09:51:17 +0000
Message-ID: <455540.c3448295495@nixpkgs.nixlore.dev>
In-Reply-To: <455540@nixpkgs.nixlore.dev>
References: <455540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455540#issuecomment-3448295495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455540-to-release-25.05 origin/release-25.05
cd .worktree/backport-455540-to-release-25.05
git switch --create backport-455540-to-release-25.05
git cherry-pick -x b3f62db201c5324ba03df121bc05c9c84ac35d3f
```
