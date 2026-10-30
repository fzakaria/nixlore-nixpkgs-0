From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draco: 1.5.7 -> 1.5.9
Date: Fri, 30 Oct 2026 17:50:17 +0000
Message-ID: <579968.c6529637938@nixpkgs.nixlore.dev>
In-Reply-To: <579968@nixpkgs.nixlore.dev>
References: <579968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579968#issuecomment-6529637938
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579968-to-release-26.05 origin/release-26.05
cd .worktree/backport-579968-to-release-26.05
git switch --create backport-579968-to-release-26.05
git cherry-pick -x 9974d4a096971d673b138cb51042d350412d9523
```
