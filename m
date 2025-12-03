From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.4.6 -> 26.4.7
Date: Wed, 03 Dec 2025 20:37:23 +0000
Message-ID: <466969.c3608745924@nixpkgs.nixlore.dev>
In-Reply-To: <466969@nixpkgs.nixlore.dev>
References: <466969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466969#issuecomment-3608745924
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-466969-to-release-25.11 origin/release-25.11
cd .worktree/backport-466969-to-release-25.11
git switch --create backport-466969-to-release-25.11
git cherry-pick -x b88e974b3aee494564a5b06794266db623ae822c
```
