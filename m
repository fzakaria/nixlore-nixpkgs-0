From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resources: 1.9.1 -> 1.10.0
Date: Sun, 08 Feb 2026 11:54:03 +0000
Message-ID: <486818.c3867056609@nixpkgs.nixlore.dev>
In-Reply-To: <486818@nixpkgs.nixlore.dev>
References: <486818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486818#issuecomment-3867056609
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486818-to-release-25.11 origin/release-25.11
cd .worktree/backport-486818-to-release-25.11
git switch --create backport-486818-to-release-25.11
git cherry-pick -x 3c9728fdc8afbdd1b7835f097eff64d548e76244
```
