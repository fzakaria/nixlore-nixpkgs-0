From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgx-psw: 2.25 -> 2.27; sgx-azure-dcap-client: 1.12.3 -> 1.13.0-pre0; nixos/aesmd: unbreak; sgx-sdk: drop
Date: Wed, 25 Mar 2026 01:03:55 +0000
Message-ID: <489368.c4122444930@nixpkgs.nixlore.dev>
In-Reply-To: <489368@nixpkgs.nixlore.dev>
References: <489368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489368#issuecomment-4122444930
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489368-to-release-25.11 origin/release-25.11
cd .worktree/backport-489368-to-release-25.11
git switch --create backport-489368-to-release-25.11
git cherry-pick -x bbbf5bd268d017d8fd961df945381d4579f12b33 6e4fc8483ea7710891e36f4f13212bf9e707f511 c7beca362be42d9265ee82c6ae3b1c1b51dfdf13 29c30249c30eeddb3f53eb7674c7f0033e10b764
```
