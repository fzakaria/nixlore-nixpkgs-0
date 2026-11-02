From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: 6.3.10.3 -> 6.3.10.6
Date: Mon, 02 Nov 2026 23:05:22 +0000
Message-ID: <581241.c6590741577@nixpkgs.nixlore.dev>
In-Reply-To: <581241@nixpkgs.nixlore.dev>
References: <581241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581241#issuecomment-6590741577
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581241-to-release-26.05 origin/release-26.05
cd .worktree/backport-581241-to-release-26.05
git switch --create backport-581241-to-release-26.05
git cherry-pick -x 7a175c16088789c9ed8af533e6bb98a81839e7e5
```
