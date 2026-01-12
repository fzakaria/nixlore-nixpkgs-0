From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: 0.14.1 -> 0.14.4
Date: Mon, 12 Jan 2026 00:11:09 +0000
Message-ID: <478758.c3736480327@nixpkgs.nixlore.dev>
In-Reply-To: <478758@nixpkgs.nixlore.dev>
References: <478758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478758#issuecomment-3736480327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-478758-to-release-25.11 origin/release-25.11
cd .worktree/backport-478758-to-release-25.11
git switch --create backport-478758-to-release-25.11
git cherry-pick -x 09c9a1c54a69af0a5ac695f44a72ff08982667e4
```
