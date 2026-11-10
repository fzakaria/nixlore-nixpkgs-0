From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle-build: 0.5.15 -> 0.5.16
Date: Tue, 10 Nov 2026 08:23:11 +0000
Message-ID: <585665.c6762587716@nixpkgs.nixlore.dev>
In-Reply-To: <585665@nixpkgs.nixlore.dev>
References: <585665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585665#issuecomment-6762587716
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-585665-to-release-26.05 origin/release-26.05
cd .worktree/backport-585665-to-release-26.05
git switch --create backport-585665-to-release-26.05
git cherry-pick -x 8309f8a282ad309ebaaec02ba327123ec4bcc4cd
```
