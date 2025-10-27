From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beangulp: fix build, fava: 1.30.6 -> 1.30.7
Date: Mon, 27 Oct 2025 10:57:26 +0000
Message-ID: <451933.c3450692297@nixpkgs.nixlore.dev>
In-Reply-To: <451933@nixpkgs.nixlore.dev>
References: <451933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451933#issuecomment-3450692297
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451933-to-release-25.05 origin/release-25.05
cd .worktree/backport-451933-to-release-25.05
git switch --create backport-451933-to-release-25.05
git cherry-pick -x 71eb4a12323323d858cb36df69aa9101f0efc5f2 6275c708fb42c75458a898b57ad2ac81d532f932
```
