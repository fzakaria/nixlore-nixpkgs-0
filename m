From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.23.6 -> 0.23.7
Date: Tue, 19 Aug 2025 21:50:22 +0000
Message-ID: <434032.c3202353783@nixpkgs.nixlore.dev>
In-Reply-To: <434032@nixpkgs.nixlore.dev>
References: <434032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434032#issuecomment-3202353783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-434032-to-release-25.05 origin/release-25.05
cd .worktree/backport-434032-to-release-25.05
git switch --create backport-434032-to-release-25.05
git cherry-pick -x f70bdf2d5fac948a6d2fea0fc54842ffa0328874
```
