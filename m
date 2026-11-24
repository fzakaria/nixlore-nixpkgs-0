From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac: add patches for CVE-2026-103227, CVE-2026-108538, CVE-2026-124030, CVE-2026-124031, CVE-2026-128239 and CVE-2026-128240
Date: Tue, 24 Nov 2026 10:48:28 +0000
Message-ID: <590836.c7129270720@nixpkgs.nixlore.dev>
In-Reply-To: <590836@nixpkgs.nixlore.dev>
References: <590836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590836#issuecomment-7129270720
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590836-to-release-26.05 origin/release-26.05
cd .worktree/backport-590836-to-release-26.05
git switch --create backport-590836-to-release-26.05
git cherry-pick -x 5c6c844c6fb566c75f14340bc5a5f55f22084734
```
