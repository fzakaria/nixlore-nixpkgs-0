From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.5.7 -> 26.6.1
Date: Thu, 04 Jun 2026 19:51:41 +0000
Message-ID: <507842.c4625584967@nixpkgs.nixlore.dev>
In-Reply-To: <507842@nixpkgs.nixlore.dev>
References: <507842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507842#issuecomment-4625584967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507842-to-release-25.11 origin/release-25.11
cd .worktree/backport-507842-to-release-25.11
git switch --create backport-507842-to-release-25.11
git cherry-pick -x 90224cab20008d43d75be7f0faac106eddb07ee8
```
