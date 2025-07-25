From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.18-2025-07-10 -> 3.2.18-2025-07-24
Date: Fri, 25 Jul 2025 23:43:18 +0000
Message-ID: <428400.c3120693868@nixpkgs.nixlore.dev>
In-Reply-To: <428400@nixpkgs.nixlore.dev>
References: <428400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428400#issuecomment-3120693868
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428400-to-release-25.05 origin/release-25.05
cd .worktree/backport-428400-to-release-25.05
git switch --create backport-428400-to-release-25.05
git cherry-pick -x 10235a7a9b22a68ba8fd4c4544c6c3e360001bab
```
