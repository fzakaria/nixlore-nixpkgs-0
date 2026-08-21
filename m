From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.47.0 -> 0.47.1
Date: Fri, 21 Aug 2026 19:33:02 +0000
Message-ID: <554811.c5374367403@nixpkgs.nixlore.dev>
In-Reply-To: <554811@nixpkgs.nixlore.dev>
References: <554811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554811#issuecomment-5374367403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-554811-to-release-26.05 origin/release-26.05
cd .worktree/backport-554811-to-release-26.05
git switch --create backport-554811-to-release-26.05
git cherry-pick -x 6195b57d6a3af4e604862f6428d98467cadc8011
```
