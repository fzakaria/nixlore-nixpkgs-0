From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitess: 23.0.0 -> 23.0.3
Date: Sat, 07 Mar 2026 23:27:52 +0000
Message-ID: <494813.c4017639986@nixpkgs.nixlore.dev>
In-Reply-To: <494813@nixpkgs.nixlore.dev>
References: <494813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494813#issuecomment-4017639986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494813-to-release-25.11 origin/release-25.11
cd .worktree/backport-494813-to-release-25.11
git switch --create backport-494813-to-release-25.11
git cherry-pick -x e6133abf885901c2c3e3ddb0335cbba380ac5597
```
