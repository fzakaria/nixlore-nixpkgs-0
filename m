From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cpython: 3.11.17 -> 3.11.18; 3.12.15 -> 3.12.16; 3.13.17 -> 3.13.18; 3.14.8 -> 3.14.10; 3.15.0 -> 3.15.2
Date: Wed, 28 Oct 2026 18:06:50 +0000
Message-ID: <580027.c6476794505@nixpkgs.nixlore.dev>
In-Reply-To: <580027@nixpkgs.nixlore.dev>
References: <580027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580027#issuecomment-6476794505
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-580027-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-580027-to-staging-26.05
git switch --create backport-580027-to-staging-26.05
git cherry-pick -x a52abe1dc98ea97036a464f5e3f9df7632b46c6b 6d4887a81cc86dd3eb986af79fa5292f99da282d f0d8eff3cd4427c0fb742ca44f8e6ceeb6347193 240b38717c975c84f0832bd9fb58b4e9e87923b5 f911d6929fd9eeb86bec8e1040d5d287c5ab59bf
```
