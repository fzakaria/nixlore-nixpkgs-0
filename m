From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt-ng: 2.17 -> 2.18
Date: Tue, 30 Jun 2026 19:18:36 +0000
Message-ID: <536483.c4847143216@nixpkgs.nixlore.dev>
In-Reply-To: <536483@nixpkgs.nixlore.dev>
References: <536483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536483#issuecomment-4847143216
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-536483-to-release-26.05 origin/release-26.05
cd .worktree/backport-536483-to-release-26.05
git switch --create backport-536483-to-release-26.05
git cherry-pick -x 03e36a44789195a1d5917db2ca6678eabeefe273
```
