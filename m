From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: mark as insecure if older than version 2.x
Date: Fri, 06 Mar 2026 17:12:23 +0000
Message-ID: <486606.c4012958837@nixpkgs.nixlore.dev>
In-Reply-To: <486606@nixpkgs.nixlore.dev>
References: <486606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486606#issuecomment-4012958837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486606-to-release-25.11 origin/release-25.11
cd .worktree/backport-486606-to-release-25.11
git switch --create backport-486606-to-release-25.11
git cherry-pick -x 56f2e827cbf31d437e4bff4b8e388fceb3e7023c bfd696ad87079a1bd25328d3b3f5de5ff7c5a632
```
