From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: 6.1.5 -> 6.1.6
Date: Mon, 22 Jun 2026 22:01:58 +0000
Message-ID: <534378.c4773467395@nixpkgs.nixlore.dev>
In-Reply-To: <534378@nixpkgs.nixlore.dev>
References: <534378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534378#issuecomment-4773467395
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-534378-to-release-25.11 origin/release-25.11
cd .worktree/backport-534378-to-release-25.11
git switch --create backport-534378-to-release-25.11
git cherry-pick -x 6baf1b45d60cdcc2eaa784dff7dd054571de4ef7
```
