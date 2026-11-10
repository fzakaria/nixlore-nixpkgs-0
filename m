From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: 18.6 -> 18.7
Date: Tue, 10 Nov 2026 19:18:46 +0000
Message-ID: <586321.c6776905535@nixpkgs.nixlore.dev>
In-Reply-To: <586321@nixpkgs.nixlore.dev>
References: <586321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586321#issuecomment-6776905535
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-586321-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-586321-to-staging-26.05
git switch --create backport-586321-to-staging-26.05
git cherry-pick -x 8951f7640998c8c743913fbbfd175ec109bb9984
```
