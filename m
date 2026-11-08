From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: A75 -> A76
Date: Sun, 08 Nov 2026 11:20:04 +0000
Message-ID: <578650.c6720836328@nixpkgs.nixlore.dev>
In-Reply-To: <578650@nixpkgs.nixlore.dev>
References: <578650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578650#issuecomment-6720836328
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578650-to-release-26.05 origin/release-26.05
cd .worktree/backport-578650-to-release-26.05
git switch --create backport-578650-to-release-26.05
git cherry-pick -x dbc31b37a9281c17b4d9d51bf8acf1bbee31f834
```
