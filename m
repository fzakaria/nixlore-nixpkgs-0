From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: 1.2.74.477.g3be53afe -> 1.2.82.428.g0ac8be2b
Date: Sat, 28 Feb 2026 22:42:11 +0000
Message-ID: <494452.c3978257189@nixpkgs.nixlore.dev>
In-Reply-To: <494452@nixpkgs.nixlore.dev>
References: <494452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494452#issuecomment-3978257189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494452-to-release-25.11 origin/release-25.11
cd .worktree/backport-494452-to-release-25.11
git switch --create backport-494452-to-release-25.11
git cherry-pick -x 29552becf25854a644c30242eb002b9c9d18de8b
```
