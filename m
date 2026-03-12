From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 12.7.1 -> 12.7.2
Date: Thu, 12 Mar 2026 14:08:30 +0000
Message-ID: <499175.c4047061607@nixpkgs.nixlore.dev>
In-Reply-To: <499175@nixpkgs.nixlore.dev>
References: <499175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499175#issuecomment-4047061607
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499175-to-release-25.11 origin/release-25.11
cd .worktree/backport-499175-to-release-25.11
git switch --create backport-499175-to-release-25.11
git cherry-pick -x 2ff43b1d533641116f1740158d121013036a7f74
```
