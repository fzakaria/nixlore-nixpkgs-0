From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmicrohttpd: 1.0.6 -> 1.0.10
Date: Tue, 15 Sep 2026 10:52:44 +0000
Message-ID: <554471.c5678992212@nixpkgs.nixlore.dev>
In-Reply-To: <554471@nixpkgs.nixlore.dev>
References: <554471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554471#issuecomment-5678992212
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-554471-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-554471-to-staging-26.05
git switch --create backport-554471-to-staging-26.05
git cherry-pick -x 5f16fc985c621df34e30cee1c56aee1f06a2b550
```
