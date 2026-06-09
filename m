From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] usbmuxd: 1.1.1+date=2023-05-05 -> 1.1.1+date=2025-12-06
Date: Tue, 09 Jun 2026 17:52:14 +0000
Message-ID: <468076.c4662492348@nixpkgs.nixlore.dev>
In-Reply-To: <468076@nixpkgs.nixlore.dev>
References: <468076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468076#issuecomment-4662492348
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-468076-to-release-26.05 origin/release-26.05
cd .worktree/backport-468076-to-release-26.05
git switch --create backport-468076-to-release-26.05
git cherry-pick -x 3afae4043a8f2f069263a6fd3711525f253c0e94 aaf2bd4a4d8b0eee6c2be0a486c0d6699f3881df 6c49efdbdc39e9c5cd5fbc7f43df184660e91ed6
```
