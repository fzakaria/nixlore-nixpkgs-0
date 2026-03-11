From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qasync: don't propagate pyqt5, use pyqt6 for checks
Date: Wed, 11 Mar 2026 10:28:54 +0000
Message-ID: <498437.c4038152686@nixpkgs.nixlore.dev>
In-Reply-To: <498437@nixpkgs.nixlore.dev>
References: <498437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498437#issuecomment-4038152686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498437-to-release-25.11 origin/release-25.11
cd .worktree/backport-498437-to-release-25.11
git switch --create backport-498437-to-release-25.11
git cherry-pick -x 918a7654f24e8fc9ba148de090f882ecb1ade883 c541577807ead3d14a3fdc2af15462179a9c3250
```
