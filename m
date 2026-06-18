From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update daskladas email
Date: Thu, 18 Jun 2026 16:40:20 +0000
Message-ID: <533011.c4744148956@nixpkgs.nixlore.dev>
In-Reply-To: <533011@nixpkgs.nixlore.dev>
References: <533011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533011#issuecomment-4744148956
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-533011-to-release-25.11 origin/release-25.11
cd .worktree/backport-533011-to-release-25.11
git switch --create backport-533011-to-release-25.11
git cherry-pick -x c35015525f403c0860804f24d09b4456a6eec3cf
```
