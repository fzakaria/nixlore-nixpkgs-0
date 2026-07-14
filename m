From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.4 -> 26.7.0
Date: Tue, 14 Jul 2026 20:44:16 +0000
Message-ID: <540099.c4973824230@nixpkgs.nixlore.dev>
In-Reply-To: <540099@nixpkgs.nixlore.dev>
References: <540099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540099#issuecomment-4973824230
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540099-to-release-26.05 origin/release-26.05
cd .worktree/backport-540099-to-release-26.05
git switch --create backport-540099-to-release-26.05
git cherry-pick -x 2feb8804f34eab8e0647d860d8f442794826b723
```
