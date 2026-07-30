From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/utmp: init, audit: 4.2 -> 4.2.1
Date: Thu, 30 Jul 2026 07:32:25 +0000
Message-ID: <547227.c5127960431@nixpkgs.nixlore.dev>
In-Reply-To: <547227@nixpkgs.nixlore.dev>
References: <547227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547227#issuecomment-5127960431
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-547227-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-547227-to-staging-26.05
git switch --create backport-547227-to-staging-26.05
git cherry-pick -x 6a0e36fbba26b8f255290a9e484eb18575a6fc35 c391d0bec6e291bd4ea5f9856a0d0ec4b524fddb 4f3ddb83536cb471870f53827da249ba8dd138e1
```
