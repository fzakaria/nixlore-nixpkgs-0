From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: 0.14.1 -> 0.14.2
Date: Thu, 15 Jan 2026 23:21:31 +0000
Message-ID: <470130.c3757349911@nixpkgs.nixlore.dev>
In-Reply-To: <470130@nixpkgs.nixlore.dev>
References: <470130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470130#issuecomment-3757349911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470130-to-release-25.11 origin/release-25.11
cd .worktree/backport-470130-to-release-25.11
git switch --create backport-470130-to-release-25.11
git cherry-pick -x b6e4a72e837aee46a59a76e1a3edcf10fa6eebb1
```
