From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.8.12 -> 0.9.1
Date: Sat, 16 May 2026 12:38:54 +0000
Message-ID: <512099.c4466872174@nixpkgs.nixlore.dev>
In-Reply-To: <512099@nixpkgs.nixlore.dev>
References: <512099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512099#issuecomment-4466872174
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512099-to-release-25.11 origin/release-25.11
cd .worktree/backport-512099-to-release-25.11
git switch --create backport-512099-to-release-25.11
git cherry-pick -x ea18c327cb53a99be5c3dded9a8efc8957c1cf27
```
