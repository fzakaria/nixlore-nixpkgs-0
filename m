From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 3.7.1 -> 3.8.0
Date: Wed, 22 Apr 2026 14:55:34 +0000
Message-ID: <511099.c4297310197@nixpkgs.nixlore.dev>
In-Reply-To: <511099@nixpkgs.nixlore.dev>
References: <511099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511099#issuecomment-4297310197
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511099-to-release-25.11 origin/release-25.11
cd .worktree/backport-511099-to-release-25.11
git switch --create backport-511099-to-release-25.11
git cherry-pick -x 7b762fd2541bda7ffcf1db93d03031cd4e33cc57
```
