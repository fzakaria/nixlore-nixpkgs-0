From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davmail: Build from source with `ant`
Date: Sun, 23 Nov 2025 01:34:06 +0000
Message-ID: <452371.c3567338371@nixpkgs.nixlore.dev>
In-Reply-To: <452371@nixpkgs.nixlore.dev>
References: <452371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452371#issuecomment-3567338371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452371-to-release-25.05 origin/release-25.05
cd .worktree/backport-452371-to-release-25.05
git switch --create backport-452371-to-release-25.05
git cherry-pick -x 03efe65029f6067d4f0cd25ca4afbe8254b477d9
```
