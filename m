From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.160 -> 1.0.161
Date: Wed, 14 Oct 2026 15:14:51 +0000
Message-ID: <573339.c6171657625@nixpkgs.nixlore.dev>
In-Reply-To: <573339@nixpkgs.nixlore.dev>
References: <573339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573339#issuecomment-6171657625
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-573339-to-release-26.05 origin/release-26.05
cd .worktree/backport-573339-to-release-26.05
git switch --create backport-573339-to-release-26.05
git cherry-pick -x a5b95dc764af850e1fb7b577e762e5e0190dc3c6
```
