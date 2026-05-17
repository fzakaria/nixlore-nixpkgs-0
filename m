From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mainsail: update nodejs to version 22
Date: Sun, 17 May 2026 18:27:28 +0000
Message-ID: <518024.c4472098610@nixpkgs.nixlore.dev>
In-Reply-To: <518024@nixpkgs.nixlore.dev>
References: <518024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518024#issuecomment-4472098610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518024-to-release-25.11 origin/release-25.11
cd .worktree/backport-518024-to-release-25.11
git switch --create backport-518024-to-release-25.11
git cherry-pick -x 308a5b74c99a2a813c9979bf338a838991228aa3
```
