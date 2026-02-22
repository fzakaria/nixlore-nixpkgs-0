From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splayer: 3.0.0-beta.9 -> 3.0.0
Date: Sun, 22 Feb 2026 02:29:16 +0000
Message-ID: <490940.c3939958400@nixpkgs.nixlore.dev>
In-Reply-To: <490940@nixpkgs.nixlore.dev>
References: <490940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490940#issuecomment-3939958400
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-490940-to-release-25.11 origin/release-25.11
cd .worktree/backport-490940-to-release-25.11
git switch --create backport-490940-to-release-25.11
git cherry-pick -x 070fbbc9778c001f0c352d1bb8608a8cd59aacb9
```
