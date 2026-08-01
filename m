From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update yarn
Date: Sat, 01 Aug 2026 13:16:20 +0000
Message-ID: <548073.c5151586696@nixpkgs.nixlore.dev>
In-Reply-To: <548073@nixpkgs.nixlore.dev>
References: <548073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548073#issuecomment-5151586696
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548073-to-release-26.05 origin/release-26.05
cd .worktree/backport-548073-to-release-26.05
git switch --create backport-548073-to-release-26.05
git cherry-pick -x e5c0b9217a4a52e70e2b200703e60bbe2ac776a4
```
