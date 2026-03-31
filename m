From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nextcloud updates
Date: Tue, 31 Mar 2026 17:00:07 +0000
Message-ID: <503786.c4164081821@nixpkgs.nixlore.dev>
In-Reply-To: <503786@nixpkgs.nixlore.dev>
References: <503786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503786#issuecomment-4164081821
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503786-to-release-25.11 origin/release-25.11
cd .worktree/backport-503786-to-release-25.11
git switch --create backport-503786-to-release-25.11
git cherry-pick -x 9f86c9e8cf9435a32567ce32ab8ef17d6248eed3 e47d43c4c1c137ad8d107b42bc5087d9b773f322 f4e5d5bb8297ad50417534b3122a125ae2d43e48
```
