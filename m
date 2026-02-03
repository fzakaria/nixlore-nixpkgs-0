From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add figsoda
Date: Tue, 03 Feb 2026 12:17:33 +0000
Message-ID: <481434.c3840967260@nixpkgs.nixlore.dev>
In-Reply-To: <481434@nixpkgs.nixlore.dev>
References: <481434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481434#issuecomment-3840967260
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481434-to-release-25.11 origin/release-25.11
cd .worktree/backport-481434-to-release-25.11
git switch --create backport-481434-to-release-25.11
git cherry-pick -x 41044d8d70b89bebbadc0062a56d7cadf8f21e92 bf8fd1821fd290a02b784dfc2700456cac269ab1 5a60e18597fe14881f7ef684e16a65e7477c9e13
```
