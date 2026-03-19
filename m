From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.52.0 -> 0.52.1
Date: Thu, 19 Mar 2026 09:33:30 +0000
Message-ID: <500255.c4088877812@nixpkgs.nixlore.dev>
In-Reply-To: <500255@nixpkgs.nixlore.dev>
References: <500255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500255#issuecomment-4088877812
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-500255-to-release-25.11 origin/release-25.11
cd .worktree/backport-500255-to-release-25.11
git switch --create backport-500255-to-release-25.11
git cherry-pick -x be91ece632ac662fc8301ade399814c454eb07c0
```
