From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix .dir-locals.el arbitrary code execution
Date: Thu, 19 Nov 2026 21:44:07 +0000
Message-ID: <587956.c7023056072@nixpkgs.nixlore.dev>
In-Reply-To: <587956@nixpkgs.nixlore.dev>
References: <587956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587956#issuecomment-7023056072
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-587956-to-release-26.05 origin/release-26.05
cd .worktree/backport-587956-to-release-26.05
git switch --create backport-587956-to-release-26.05
git cherry-pick -x 1b9e116f4d2c34428462a2baad00d91c4f43d344
```
