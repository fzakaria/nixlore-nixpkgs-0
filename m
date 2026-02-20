From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.6.7 -> 3.6.8
Date: Fri, 20 Feb 2026 04:52:40 +0000
Message-ID: <491315.c3931655651@nixpkgs.nixlore.dev>
In-Reply-To: <491315@nixpkgs.nixlore.dev>
References: <491315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491315#issuecomment-3931655651
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-491315-to-release-25.11 origin/release-25.11
cd .worktree/backport-491315-to-release-25.11
git switch --create backport-491315-to-release-25.11
git cherry-pick -x 48144375c40772884ed8376ba8eb25cca74e2022
```
