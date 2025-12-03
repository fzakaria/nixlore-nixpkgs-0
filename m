From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.4.2 -> 1.4.3
Date: Wed, 03 Dec 2025 12:39:11 +0000
Message-ID: <467244.c3606668208@nixpkgs.nixlore.dev>
In-Reply-To: <467244@nixpkgs.nixlore.dev>
References: <467244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467244#issuecomment-3606668208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467244-to-release-25.11 origin/release-25.11
cd .worktree/backport-467244-to-release-25.11
git switch --create backport-467244-to-release-25.11
git cherry-pick -x 48b82e1cd33840a13a6ab53652dbbf8ab9efedd6 4ed4b3cff61277d38c1d56c490bcb0c1f0ead9cc
```
