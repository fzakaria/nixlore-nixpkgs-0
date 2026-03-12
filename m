From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.20.1 -> 0.21.0
Date: Thu, 12 Mar 2026 21:38:07 +0000
Message-ID: <499128.c4050348060@nixpkgs.nixlore.dev>
In-Reply-To: <499128@nixpkgs.nixlore.dev>
References: <499128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499128#issuecomment-4050348060
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499128-to-release-25.11 origin/release-25.11
cd .worktree/backport-499128-to-release-25.11
git switch --create backport-499128-to-release-25.11
git cherry-pick -x ec31d4ad5d388240a35c478aafc9c168acc56038
```
