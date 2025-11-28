From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartero: 0.2.4 -> 25.0
Date: Fri, 28 Nov 2025 03:57:33 +0000
Message-ID: <465323.c3587837155@nixpkgs.nixlore.dev>
In-Reply-To: <465323@nixpkgs.nixlore.dev>
References: <465323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465323#issuecomment-3587837155
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-465323-to-release-25.11 origin/release-25.11
cd .worktree/backport-465323-to-release-25.11
git switch --create backport-465323-to-release-25.11
git cherry-pick -x d4868797732fae4a6cb42a214404a99664213075
```
