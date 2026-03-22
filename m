From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja, vikunja-destop: 2.1.0 -> 2.2.0
Date: Sun, 22 Mar 2026 13:42:06 +0000
Message-ID: <501656.c4106280457@nixpkgs.nixlore.dev>
In-Reply-To: <501656@nixpkgs.nixlore.dev>
References: <501656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501656#issuecomment-4106280457
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501656-to-release-25.11 origin/release-25.11
cd .worktree/backport-501656-to-release-25.11
git switch --create backport-501656-to-release-25.11
git cherry-pick -x f42ffdbe5f849d9463c834478b07912b950264c5 d4c5abafeb874bba68a87f948ec6ea8329f01557
```
