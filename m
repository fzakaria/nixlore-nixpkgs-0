From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.1 -> 26.6.2
Date: Wed, 20 May 2026 05:20:27 +0000
Message-ID: <522011.c4494764423@nixpkgs.nixlore.dev>
In-Reply-To: <522011@nixpkgs.nixlore.dev>
References: <522011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522011#issuecomment-4494764423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-522011-to-release-25.11 origin/release-25.11
cd .worktree/backport-522011-to-release-25.11
git switch --create backport-522011-to-release-25.11
git cherry-pick -x f5b2cc6dda9fb74849961665c5a40bed28f35e31
```
