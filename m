From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: fix cross-compilation build
Date: Tue, 16 Dec 2025 04:22:24 +0000
Message-ID: <470353.c3658717978@nixpkgs.nixlore.dev>
In-Reply-To: <470353@nixpkgs.nixlore.dev>
References: <470353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470353#issuecomment-3658717978
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470353-to-release-25.11 origin/release-25.11
cd .worktree/backport-470353-to-release-25.11
git switch --create backport-470353-to-release-25.11
git cherry-pick -x 0dd94f05b04768c808d19c2e28dfae19105e5c2f
```
