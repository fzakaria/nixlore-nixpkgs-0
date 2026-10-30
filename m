From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artalk: fix generation of shell completion, enable structuredAttrs
Date: Fri, 30 Oct 2026 05:53:54 +0000
Message-ID: <580732.c6516046485@nixpkgs.nixlore.dev>
In-Reply-To: <580732@nixpkgs.nixlore.dev>
References: <580732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580732#issuecomment-6516046485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580732-to-release-26.05 origin/release-26.05
cd .worktree/backport-580732-to-release-26.05
git switch --create backport-580732-to-release-26.05
git cherry-pick -x 89c4507d78ad79cbf2754c9bdf974db1832c4057 91e55614ad3e603e888e7e125f7324e458f961e2
```
