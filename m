From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] keycloak-config-cli: init at 6.4.0
Date: Wed, 01 Apr 2026 22:20:08 +0000
Message-ID: <505335.c4173304731@nixpkgs.nixlore.dev>
In-Reply-To: <505335@nixpkgs.nixlore.dev>
References: <505335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505335#issuecomment-4173304731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505335-to-release-25.11 origin/release-25.11
cd .worktree/backport-505335-to-release-25.11
git switch --create backport-505335-to-release-25.11
git cherry-pick -x 4932346201308917ecbbb7087323a83fcdb45eeb
```
