From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: remove unused args and add meta.mainProgram
Date: Wed, 06 Aug 2025 06:00:30 +0000
Message-ID: <431310.c3157509614@nixpkgs.nixlore.dev>
In-Reply-To: <431310@nixpkgs.nixlore.dev>
References: <431310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431310#issuecomment-3157509614
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-431310-to-release-25.05 origin/release-25.05
cd .worktree/backport-431310-to-release-25.05
git switch --create backport-431310-to-release-25.05
git cherry-pick -x 483efb8d130f4a3c016efed33f2221aff24f95c4 093d9ba28cdcde43d760df1d5e8ea581f5e64a08
```
