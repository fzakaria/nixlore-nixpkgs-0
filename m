From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.2 -> 26.6.3
Date: Thu, 04 Jun 2026 19:19:36 +0000
Message-ID: <528057.c4625363471@nixpkgs.nixlore.dev>
In-Reply-To: <528057@nixpkgs.nixlore.dev>
References: <528057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528057#issuecomment-4625363471
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-528057-to-release-25.11 origin/release-25.11
cd .worktree/backport-528057-to-release-25.11
git switch --create backport-528057-to-release-25.11
git cherry-pick -x 8e6c666e62136dcac91d57ee9de571d65f699d55
```
