From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezgzip: init at 0.2.3
Date: Mon, 29 Dec 2025 17:19:42 +0000
Message-ID: <474699.c3697079302@nixpkgs.nixlore.dev>
In-Reply-To: <474699@nixpkgs.nixlore.dev>
References: <474699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474699#issuecomment-3697079302
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474699-to-release-25.11 origin/release-25.11
cd .worktree/backport-474699-to-release-25.11
git switch --create backport-474699-to-release-25.11
git cherry-pick -x 647c096395e1db9a11c34eaf75977e883cd14bba
```
