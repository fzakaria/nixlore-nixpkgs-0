From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-05-04 -> 0-unstable-2026-06-05, chromium-hsts-preload-list: init at 151.0.7891.2
Date: Tue, 11 Aug 2026 09:42:37 +0000
Message-ID: <528042.c5251509423@nixpkgs.nixlore.dev>
In-Reply-To: <528042@nixpkgs.nixlore.dev>
References: <528042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528042#issuecomment-5251509423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528042-to-release-26.05 origin/release-26.05
cd .worktree/backport-528042-to-release-26.05
git switch --create backport-528042-to-release-26.05
git cherry-pick -x 696dfc991b1a980164849bbad98a55acbcba6049 0c81eaadca25a8fcfeeb2a0dc46cb9a481d4ebf2
```
