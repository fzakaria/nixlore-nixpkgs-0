From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: 1.10.2 -> 1.10.3
Date: Sat, 07 Feb 2026 17:04:17 +0000
Message-ID: <487738.c3864851030@nixpkgs.nixlore.dev>
In-Reply-To: <487738@nixpkgs.nixlore.dev>
References: <487738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487738#issuecomment-3864851030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487738-to-release-25.11 origin/release-25.11
cd .worktree/backport-487738-to-release-25.11
git switch --create backport-487738-to-release-25.11
git cherry-pick -x 87b0c53ad95b87946f868eeebf255c6161d86047 f4a70e52a711d62f5a73b5ed1ec7f4d1e7968bc0
```
