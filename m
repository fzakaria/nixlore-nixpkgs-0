From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ctrl-os: handle team with external membership
Date: Thu, 15 Jan 2026 08:56:42 +0000
Message-ID: <478793.c3753629296@nixpkgs.nixlore.dev>
In-Reply-To: <478793@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793#issuecomment-3753629296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-478793-to-release-25.11 origin/release-25.11
cd .worktree/backport-478793-to-release-25.11
git switch --create backport-478793-to-release-25.11
git cherry-pick -x b9900f0f0fd8c76c639dd55708208b5efd009ca1 2967d4ffe0716ce7c74a45d64014c26d7b3a5767
```
