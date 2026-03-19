From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.7.10 -> 2.7.12
Date: Thu, 19 Mar 2026 03:12:09 +0000
Message-ID: <500589.c4087418796@nixpkgs.nixlore.dev>
In-Reply-To: <500589@nixpkgs.nixlore.dev>
References: <500589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500589#issuecomment-4087418796
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500589-to-release-25.11 origin/release-25.11
cd .worktree/backport-500589-to-release-25.11
git switch --create backport-500589-to-release-25.11
git cherry-pick -x 55443ff5d9c9154b981b3f42fa32d731fb291d92
```
