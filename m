From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: 1.3.14-stable -> 1.3.17-stable
Date: Mon, 06 Apr 2026 06:05:22 +0000
Message-ID: <507122.c4190608917@nixpkgs.nixlore.dev>
In-Reply-To: <507122@nixpkgs.nixlore.dev>
References: <507122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507122#issuecomment-4190608917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-507122-to-release-25.11 origin/release-25.11
cd .worktree/backport-507122-to-release-25.11
git switch --create backport-507122-to-release-25.11
git cherry-pick -x 65e4298536ae4093b42ae2c0709bf96a4d4ad1ec
```
