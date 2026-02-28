From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: simplify version definitions
Date: Sat, 28 Feb 2026 14:27:05 +0000
Message-ID: <493765.c3977237811@nixpkgs.nixlore.dev>
In-Reply-To: <493765@nixpkgs.nixlore.dev>
References: <493765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493765#issuecomment-3977237811
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493765-to-release-25.11 origin/release-25.11
cd .worktree/backport-493765-to-release-25.11
git switch --create backport-493765-to-release-25.11
git cherry-pick -x eac682cd51eb69c570886e1890a4a59b426badd0 303884b3cbcf012e07ee67872b0f2aa8254122ae
```
