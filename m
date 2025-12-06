From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: make deno available to python dependents
Date: Sat, 06 Dec 2025 10:36:26 +0000
Message-ID: <466381.c3619884710@nixpkgs.nixlore.dev>
In-Reply-To: <466381@nixpkgs.nixlore.dev>
References: <466381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466381#issuecomment-3619884710
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466381-to-release-25.05 origin/release-25.05
cd .worktree/backport-466381-to-release-25.05
git switch --create backport-466381-to-release-25.05
git cherry-pick -x 89b0cab3ee8f3f1b00d968fc21afa8091a6b024d
```
