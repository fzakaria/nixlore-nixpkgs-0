From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.34.5 -> 1.34.6
Date: Fri, 19 Dec 2025 03:44:39 +0000
Message-ID: <469130.c3673365615@nixpkgs.nixlore.dev>
In-Reply-To: <469130@nixpkgs.nixlore.dev>
References: <469130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469130#issuecomment-3673365615
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-469130-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-469130-to-staging-25.05
git switch --create backport-469130-to-staging-25.05
git cherry-pick -x 9999bd59d0785859cf4472900448f98ae533c634
```
