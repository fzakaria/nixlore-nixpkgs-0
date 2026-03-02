From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.1 -> 1.3.2
Date: Mon, 02 Mar 2026 00:27:23 +0000
Message-ID: <487644.c3981402555@nixpkgs.nixlore.dev>
In-Reply-To: <487644@nixpkgs.nixlore.dev>
References: <487644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487644#issuecomment-3981402555
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-487644-to-release-25.11 origin/release-25.11
cd .worktree/backport-487644-to-release-25.11
git switch --create backport-487644-to-release-25.11
git cherry-pick -x 51f80dff2cd26941b456a97fe80631bdbcdbffa1
```
