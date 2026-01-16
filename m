From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Fri, 16 Jan 2026 19:52:32 +0000
Message-ID: <472934.c3761564290@nixpkgs.nixlore.dev>
In-Reply-To: <472934@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#issuecomment-3761564290
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-472934-to-release-25.11 origin/release-25.11
cd .worktree/backport-472934-to-release-25.11
git switch --create backport-472934-to-release-25.11
git cherry-pick -x f0f48f018dc4deee54bc3f280a3ba6c80074d13c ba32dedce4fea8122148b562680c376571d471b7
```
