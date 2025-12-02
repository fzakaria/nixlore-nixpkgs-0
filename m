From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 11.0.12 -> 11.0.14
Date: Tue, 02 Dec 2025 10:02:45 +0000
Message-ID: <466840.c3601208700@nixpkgs.nixlore.dev>
In-Reply-To: <466840@nixpkgs.nixlore.dev>
References: <466840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466840#issuecomment-3601208700
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466840-to-release-25.05 origin/release-25.05
cd .worktree/backport-466840-to-release-25.05
git switch --create backport-466840-to-release-25.05
git cherry-pick -x 7b4ce9c5faaff502556b9db8223bc7058b718718
```
