From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.83.0 -> 7.84.0
Date: Sat, 10 Jan 2026 04:23:31 +0000
Message-ID: <478187.c3731805883@nixpkgs.nixlore.dev>
In-Reply-To: <478187@nixpkgs.nixlore.dev>
References: <478187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478187#issuecomment-3731805883
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-478187-to-release-25.11 origin/release-25.11
cd .worktree/backport-478187-to-release-25.11
git switch --create backport-478187-to-release-25.11
git cherry-pick -x c6c720452bb109f1720276abe3c0b2fd03e43291
```
