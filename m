From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oo7: 0.5.0 -> 0.6.0; update upstream repo
Date: Sat, 28 Feb 2026 19:37:16 +0000
Message-ID: <495273.c3977638524@nixpkgs.nixlore.dev>
In-Reply-To: <495273@nixpkgs.nixlore.dev>
References: <495273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495273#issuecomment-3977638524
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-495273-to-release-25.11 origin/release-25.11
cd .worktree/backport-495273-to-release-25.11
git switch --create backport-495273-to-release-25.11
git cherry-pick -x e57e5909a1adf024a023e90e34a1bb0f7b49d0c1
```
