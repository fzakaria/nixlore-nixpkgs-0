From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7: 7.1.4 -> 7.1.5
Date: Mon, 22 Jun 2026 21:57:15 +0000
Message-ID: <534379.c4773436251@nixpkgs.nixlore.dev>
In-Reply-To: <534379@nixpkgs.nixlore.dev>
References: <534379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534379#issuecomment-4773436251
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-534379-to-release-25.11 origin/release-25.11
cd .worktree/backport-534379-to-release-25.11
git switch --create backport-534379-to-release-25.11
git cherry-pick -x bdc801e3c9e818beaa66cb15f759e4a1917a2b0a
```
