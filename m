From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 3.4.7 -> 3.5.2
Date: Thu, 30 Oct 2025 22:44:41 +0000
Message-ID: <447219.c3470527306@nixpkgs.nixlore.dev>
In-Reply-To: <447219@nixpkgs.nixlore.dev>
References: <447219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447219#issuecomment-3470527306
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447219-to-release-25.05 origin/release-25.05
cd .worktree/backport-447219-to-release-25.05
git switch --create backport-447219-to-release-25.05
git cherry-pick -x aeeb97eb190a98aa340a806404dc48cade666df7 f9bf90c4b5f049cd492be5059e9b65dedc3023e4 28b018d923632b4eb9be1850e19f66ada476aa03 392c7197695885408659a4a46c40e2c43a6e4a20 b5d03c91faa799edb3f3741173a22ca10077bbac
```
