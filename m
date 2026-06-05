From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: refuse to wipe ESP when no generations found
Date: Fri, 05 Jun 2026 21:45:20 +0000
Message-ID: <528461.c4635772754@nixpkgs.nixlore.dev>
In-Reply-To: <528461@nixpkgs.nixlore.dev>
References: <528461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528461#issuecomment-4635772754
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528461-to-release-26.05 origin/release-26.05
cd .worktree/backport-528461-to-release-26.05
git switch --create backport-528461-to-release-26.05
git cherry-pick -x 919b70b29fc607d1d76f1e3e621d969c7ab13b8e
```
