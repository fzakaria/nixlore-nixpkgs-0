From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: 0.6.3 -> 0.6.4
Date: Sat, 05 Dec 2026 20:52:22 +0000
Message-ID: <597938.c7445178987@nixpkgs.nixlore.dev>
In-Reply-To: <597938@nixpkgs.nixlore.dev>
References: <597938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597938#issuecomment-7445178987
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-597938-to-release-26.05 origin/release-26.05
cd .worktree/backport-597938-to-release-26.05
git switch --create backport-597938-to-release-26.05
git cherry-pick -x 93f2660eb0678eda77c6541424a6388c4f79735f
```
