From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: 2.41.3 -> 2.42
Date: Mon, 06 Apr 2026 07:14:54 +0000
Message-ID: <507117.c4190867656@nixpkgs.nixlore.dev>
In-Reply-To: <507117@nixpkgs.nixlore.dev>
References: <507117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507117#issuecomment-4190867656
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-507117-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-507117-to-staging-25.11
git switch --create backport-507117-to-staging-25.11
git cherry-pick -x 9cb7c50195654b80ea09a225a7c246f146462fca 4096ee569c1f33203eab942bfb2216b7d995e924 8d4e67943ea318d486ceb42fc2bb73f2d76f9c41 40316d7ea7a8c998412669311cb06cf4245d52c0
```
