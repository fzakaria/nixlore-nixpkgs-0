From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gsoap,voms}: enable on darwin
Date: Sun, 21 Dec 2025 16:50:12 +0000
Message-ID: <471093.c3679087095@nixpkgs.nixlore.dev>
In-Reply-To: <471093@nixpkgs.nixlore.dev>
References: <471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471093#issuecomment-3679087095
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-471093-to-release-25.11 origin/release-25.11
cd .worktree/backport-471093-to-release-25.11
git switch --create backport-471093-to-release-25.11
git cherry-pick -x a634d9ca111b9930a23677949ec4c27410148ab8 f3a668ee61a803323d40c6b64a5d16eae1189152
```
