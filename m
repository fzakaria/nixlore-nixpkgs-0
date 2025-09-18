From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci.eval.compare: keep warnings as warnings rather than raising them as errors
Date: Thu, 18 Sep 2025 15:51:53 +0000
Message-ID: <444044.c3308253907@nixpkgs.nixlore.dev>
In-Reply-To: <444044@nixpkgs.nixlore.dev>
References: <444044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444044#issuecomment-3308253907
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-444044-to-release-25.05 origin/release-25.05
cd .worktree/backport-444044-to-release-25.05
git switch --create backport-444044-to-release-25.05
git cherry-pick -x 3d0e2841b8bd8cf58b59cb19752d8441fff17f4e
```
