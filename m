From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 1.0.5 -> 1.1.2
Date: Sat, 27 Jun 2026 15:07:07 +0000
Message-ID: <528155.c4818611974@nixpkgs.nixlore.dev>
In-Reply-To: <528155@nixpkgs.nixlore.dev>
References: <528155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528155#issuecomment-4818611974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-528155-to-release-25.11 origin/release-25.11
cd .worktree/backport-528155-to-release-25.11
git switch --create backport-528155-to-release-25.11
git cherry-pick -x caf0d2495bce3edcf02b48dd39d6743acda8f0e9
```
