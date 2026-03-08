From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irrd: 4.5.0 -> 4.5.1
Date: Sun, 08 Mar 2026 20:03:08 +0000
Message-ID: <497968.c4019885723@nixpkgs.nixlore.dev>
In-Reply-To: <497968@nixpkgs.nixlore.dev>
References: <497968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497968#issuecomment-4019885723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-497968-to-release-25.11 origin/release-25.11
cd .worktree/backport-497968-to-release-25.11
git switch --create backport-497968-to-release-25.11
git cherry-pick -x 5c6d0eefa9e4c352d868c743df61cd5889d0dc9e 24ad083da8efa9d736d8d93ae0e744934e5bec42
```
