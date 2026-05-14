From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.4.3 -> 2.4.4
Date: Thu, 14 May 2026 19:13:15 +0000
Message-ID: <519492.c4453933114@nixpkgs.nixlore.dev>
In-Reply-To: <519492@nixpkgs.nixlore.dev>
References: <519492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519492#issuecomment-4453933114
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519492-to-release-25.11 origin/release-25.11
cd .worktree/backport-519492-to-release-25.11
git switch --create backport-519492-to-release-25.11
git cherry-pick -x 5e3f45871855e8f4868d2290b473b26693147b7f a12530317ab93135f25e225a34ca2409b8255eb3
```
