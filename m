From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: handle mount/automount changes more robustly
Date: Fri, 20 Feb 2026 21:20:21 +0000
Message-ID: <490859.c3937211679@nixpkgs.nixlore.dev>
In-Reply-To: <490859@nixpkgs.nixlore.dev>
References: <490859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490859#issuecomment-3937211679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490859-to-release-25.11 origin/release-25.11
cd .worktree/backport-490859-to-release-25.11
git switch --create backport-490859-to-release-25.11
git cherry-pick -x f36a79d39bb45102dc2f8179f046d6004fa9e0e0
```
