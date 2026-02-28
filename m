From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: add darwin support
Date: Sat, 28 Feb 2026 23:02:11 +0000
Message-ID: <485545.c3978387649@nixpkgs.nixlore.dev>
In-Reply-To: <485545@nixpkgs.nixlore.dev>
References: <485545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485545#issuecomment-3978387649
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485545-to-release-25.11 origin/release-25.11
cd .worktree/backport-485545-to-release-25.11
git switch --create backport-485545-to-release-25.11
git cherry-pick -x 61f5255b2a89a0daf6215fe42f544c3f4f8709db
```
