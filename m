From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.92 -> 2.92rel2
Date: Mon, 11 May 2026 17:44:28 +0000
Message-ID: <519082.c4423289432@nixpkgs.nixlore.dev>
In-Reply-To: <519082@nixpkgs.nixlore.dev>
References: <519082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519082#issuecomment-4423289432
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519082-to-release-25.11 origin/release-25.11
cd .worktree/backport-519082-to-release-25.11
git switch --create backport-519082-to-release-25.11
git cherry-pick -x 6482b46d61ba9f0c1f0404415f4b5963300754ff
```
