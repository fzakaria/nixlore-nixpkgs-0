From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shottr: 1.9 -> 1.9.1
Date: Sat, 20 Dec 2025 13:15:18 +0000
Message-ID: <472683.c3677816020@nixpkgs.nixlore.dev>
In-Reply-To: <472683@nixpkgs.nixlore.dev>
References: <472683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472683#issuecomment-3677816020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472683-to-release-25.11 origin/release-25.11
cd .worktree/backport-472683-to-release-25.11
git switch --create backport-472683-to-release-25.11
git cherry-pick -x a9919366f0751f782a5afdd0f5b633d5f64a9f67
```
