From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.5.0 -> 26.5.1
Date: Fri, 16 Jan 2026 21:06:33 +0000
Message-ID: <480113.c3761813993@nixpkgs.nixlore.dev>
In-Reply-To: <480113@nixpkgs.nixlore.dev>
References: <480113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480113#issuecomment-3761813993
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480113-to-release-25.11 origin/release-25.11
cd .worktree/backport-480113-to-release-25.11
git switch --create backport-480113-to-release-25.11
git cherry-pick -x c443f180b70ff5f2328408bf9fbd3983e43a904d
```
