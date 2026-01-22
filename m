From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_lqx: 6.18.4 -> 6.18.6
Date: Thu, 22 Jan 2026 10:47:48 +0000
Message-ID: <482555.c3783732360@nixpkgs.nixlore.dev>
In-Reply-To: <482555@nixpkgs.nixlore.dev>
References: <482555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482555#issuecomment-3783732360
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-482555-to-release-25.11 origin/release-25.11
cd .worktree/backport-482555-to-release-25.11
git switch --create backport-482555-to-release-25.11
git cherry-pick -x d7a4a15448b743c7b131f1abbab92801607d91d6
```
