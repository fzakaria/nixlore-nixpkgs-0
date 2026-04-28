From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phylophlan: 3.1.1 -> 3.2.1
Date: Tue, 28 Apr 2026 17:47:23 +0000
Message-ID: <504016.c4337793114@nixpkgs.nixlore.dev>
In-Reply-To: <504016@nixpkgs.nixlore.dev>
References: <504016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504016#issuecomment-4337793114
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-504016-to-release-25.11 origin/release-25.11
cd .worktree/backport-504016-to-release-25.11
git switch --create backport-504016-to-release-25.11
git cherry-pick -x b386fc280a9517c4532d8563ed8afb3b6ffcc3a2
```
