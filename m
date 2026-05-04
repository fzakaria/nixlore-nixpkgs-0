From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-wallet-core: 1.3.1 -> 1.5.10
Date: Mon, 04 May 2026 15:11:00 +0000
Message-ID: <515750.c4372174063@nixpkgs.nixlore.dev>
In-Reply-To: <515750@nixpkgs.nixlore.dev>
References: <515750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515750#issuecomment-4372174063
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-515750-to-release-25.11 origin/release-25.11
cd .worktree/backport-515750-to-release-25.11
git switch --create backport-515750-to-release-25.11
git cherry-pick -x ccfb472b0dd080197f73fb1a27972cc83adeb822
```
