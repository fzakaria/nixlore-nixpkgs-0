From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.4.0 -> 26.4.1
Date: Sun, 19 Oct 2025 09:11:25 +0000
Message-ID: <453261.c3419483576@nixpkgs.nixlore.dev>
In-Reply-To: <453261@nixpkgs.nixlore.dev>
References: <453261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453261#issuecomment-3419483576
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-453261-to-release-25.05 origin/release-25.05
cd .worktree/backport-453261-to-release-25.05
git switch --create backport-453261-to-release-25.05
git cherry-pick -x 0b0bcb1bad1f45b969d248ce10cc1526ef6442da
```
