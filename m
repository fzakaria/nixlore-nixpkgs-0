From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linphonePackages.linphone-desktop: 6.2.0 -> 6.2.4, build against OpenSSL instead of mbedtls
Date: Wed, 18 Nov 2026 10:16:39 +0000
Message-ID: <587260.c6975571513@nixpkgs.nixlore.dev>
In-Reply-To: <587260@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260#issuecomment-6975571513
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-587260-to-release-26.05 origin/release-26.05
cd .worktree/backport-587260-to-release-26.05
git switch --create backport-587260-to-release-26.05
git cherry-pick -x a3772aa0a6271812b03b726d07ceeced27861f1f 8e6bb82bfcafe5d753272c71ca123364c7d60eee aace9e934f3000e459cbe76a366224cddba8047f 5f034514b27dda0e870f39b4e658b4297fc680bb eafcedd07326d01871ded1c8196438b2f0ea464f
```
