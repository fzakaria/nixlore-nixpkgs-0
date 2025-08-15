From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Fri, 15 Aug 2025 20:16:28 +0000
Message-ID: <430136.c3192613882@nixpkgs.nixlore.dev>
In-Reply-To: <430136@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#issuecomment-3192613882
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430136-to-release-25.05 origin/release-25.05
cd .worktree/backport-430136-to-release-25.05
git switch --create backport-430136-to-release-25.05
git cherry-pick -x 5d75012b621292c8215f70f68b1640c5f07eb790 725442d69ca3d0f7c902626665fca83c01602ce3 8b9723146053ce5b4b067567f679e08098cb1512
```
