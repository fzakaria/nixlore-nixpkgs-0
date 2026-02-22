From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.10.7 -> 3.10.8
Date: Sun, 22 Feb 2026 18:49:31 +0000
Message-ID: <492715.c3941519154@nixpkgs.nixlore.dev>
In-Reply-To: <492715@nixpkgs.nixlore.dev>
References: <492715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492715#issuecomment-3941519154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-492715-to-release-25.11 origin/release-25.11
cd .worktree/backport-492715-to-release-25.11
git switch --create backport-492715-to-release-25.11
git cherry-pick -x bcfc60d4a6be90298124fbc79da34476b3468219
```
