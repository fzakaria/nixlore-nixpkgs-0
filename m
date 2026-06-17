From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebrowser-quantum: 1.2.2-stable -> 1.3.3-stable
Date: Wed, 17 Jun 2026 07:52:00 +0000
Message-ID: <529626.c4727415714@nixpkgs.nixlore.dev>
In-Reply-To: <529626@nixpkgs.nixlore.dev>
References: <529626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529626#issuecomment-4727415714
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529626-to-release-25.11 origin/release-25.11
cd .worktree/backport-529626-to-release-25.11
git switch --create backport-529626-to-release-25.11
git cherry-pick -x 2301135f97aff6e978fbd29ab81d61bd5a67ff39
```
