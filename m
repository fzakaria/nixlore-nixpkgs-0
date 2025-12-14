From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optnix: 0.3.0 -> 0.3.1
Date: Sun, 14 Dec 2025 10:19:46 +0000
Message-ID: <470673.c3650665000@nixpkgs.nixlore.dev>
In-Reply-To: <470673@nixpkgs.nixlore.dev>
References: <470673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470673#issuecomment-3650665000
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470673-to-release-25.11 origin/release-25.11
cd .worktree/backport-470673-to-release-25.11
git switch --create backport-470673-to-release-25.11
git cherry-pick -x 35ac3d59c758d1098ef5ac8b292298fa1a6a14ea
```
