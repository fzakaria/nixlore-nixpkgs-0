From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update jupyterlab, jupyterlite-core, notebook
Date: Thu, 01 Oct 2026 15:12:45 +0000
Message-ID: <568690.c5934340305@nixpkgs.nixlore.dev>
In-Reply-To: <568690@nixpkgs.nixlore.dev>
References: <568690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568690#issuecomment-5934340305
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-568690-to-release-26.05 origin/release-26.05
cd .worktree/backport-568690-to-release-26.05
git switch --create backport-568690-to-release-26.05
git cherry-pick -x 83e17a98f8ce0acd3e43d8f7f3950a103912755f 6c8c277d470371ceb77dfaa6c1cf27cbc4266f4a 9696cbf8931d6f6ff178d6da08d4eb37d4647e8d
```
