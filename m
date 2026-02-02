From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: mark broken on x86_64-darwin
Date: Mon, 02 Feb 2026 05:52:26 +0000
Message-ID: <486138.c3833078575@nixpkgs.nixlore.dev>
In-Reply-To: <486138@nixpkgs.nixlore.dev>
References: <486138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486138#issuecomment-3833078575
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486138-to-release-25.11 origin/release-25.11
cd .worktree/backport-486138-to-release-25.11
git switch --create backport-486138-to-release-25.11
git cherry-pick -x 14d963ec62e31f20de390781ac8613ee53cda027
```
