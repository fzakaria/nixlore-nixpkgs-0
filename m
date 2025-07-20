From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 24.1 -> 25
Date: Sun, 20 Jul 2025 17:20:48 +0000
Message-ID: <426972.c3094660280@nixpkgs.nixlore.dev>
In-Reply-To: <426972@nixpkgs.nixlore.dev>
References: <426972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426972#issuecomment-3094660280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426972-to-release-25.05 origin/release-25.05
cd .worktree/backport-426972-to-release-25.05
git switch --create backport-426972-to-release-25.05
git cherry-pick -x 2f11edd26d6c164bd42b9dce55a35b612607a880
```
