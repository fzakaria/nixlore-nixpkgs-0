From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkcs11-provider: 1.1 -> 1.2.0; kryoptic: 1.4.0 -> 1.5.0
Date: Tue, 10 Mar 2026 07:42:36 +0000
Message-ID: <498152.c4029343653@nixpkgs.nixlore.dev>
In-Reply-To: <498152@nixpkgs.nixlore.dev>
References: <498152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498152#issuecomment-4029343653
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-498152-to-release-25.11 origin/release-25.11
cd .worktree/backport-498152-to-release-25.11
git switch --create backport-498152-to-release-25.11
git cherry-pick -x fe92e82ede4b4ba2e90a253e2009b35b13eb0542 ce4ff91c9119b1296461bf5a0076f42963029469
```
