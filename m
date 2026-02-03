From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 30.1 -> 30.2
Date: Tue, 03 Feb 2026 08:57:14 +0000
Message-ID: <478769.c3839979863@nixpkgs.nixlore.dev>
In-Reply-To: <478769@nixpkgs.nixlore.dev>
References: <478769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478769#issuecomment-3839979863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-478769-to-release-25.11 origin/release-25.11
cd .worktree/backport-478769-to-release-25.11
git switch --create backport-478769-to-release-25.11
git cherry-pick -x a48d0320124695f110fd1694377a03985bfd37b8
```
