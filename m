From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/notify_push: add release notes entry
Date: Fri, 21 Nov 2025 20:04:38 +0000
Message-ID: <460044.c3564427603@nixpkgs.nixlore.dev>
In-Reply-To: <460044@nixpkgs.nixlore.dev>
References: <460044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460044#issuecomment-3564427603
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460044-to-release-25.05 origin/release-25.05
cd .worktree/backport-460044-to-release-25.05
git switch --create backport-460044-to-release-25.05
git cherry-pick -x 3dbf61664ae11987bd98547dbd6632d80b2da71c
```
