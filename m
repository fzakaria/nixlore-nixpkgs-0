From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcs: 1.2.0 -> 1.2.1
Date: Fri, 13 Feb 2026 07:53:45 +0000
Message-ID: <490028.c3895455282@nixpkgs.nixlore.dev>
In-Reply-To: <490028@nixpkgs.nixlore.dev>
References: <490028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490028#issuecomment-3895455282
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490028-to-release-25.11 origin/release-25.11
cd .worktree/backport-490028-to-release-25.11
git switch --create backport-490028-to-release-25.11
git cherry-pick -x 21a863ec81769ea1b33441a64d722b17030275fe
```
