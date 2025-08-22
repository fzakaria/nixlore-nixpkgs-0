From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependabot-cli: 1.68.0 -> 1.71.0
Date: Fri, 22 Aug 2025 16:53:41 +0000
Message-ID: <435123.c3215007031@nixpkgs.nixlore.dev>
In-Reply-To: <435123@nixpkgs.nixlore.dev>
References: <435123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435123#issuecomment-3215007031
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435123-to-release-25.05 origin/release-25.05
cd .worktree/backport-435123-to-release-25.05
git switch --create backport-435123-to-release-25.05
git cherry-pick -x 3ab6b3d198505d22ce3b9b2da6040ed38efb1109
```
