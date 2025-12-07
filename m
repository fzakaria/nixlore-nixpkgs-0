From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdns-scanner: 0.25.2 -> 0.26.0
Date: Sun, 07 Dec 2025 21:15:51 +0000
Message-ID: <468703.c3623413738@nixpkgs.nixlore.dev>
In-Reply-To: <468703@nixpkgs.nixlore.dev>
References: <468703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468703#issuecomment-3623413738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-468703-to-release-25.11 origin/release-25.11
cd .worktree/backport-468703-to-release-25.11
git switch --create backport-468703-to-release-25.11
git cherry-pick -x edf759d17f491221901527ea2361c56f6d376729
```
