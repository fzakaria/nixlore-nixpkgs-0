From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pangolin-cli: 0.8.3 -> 0.10.1
Date: Wed, 09 Sep 2026 09:21:06 +0000
Message-ID: <531273.c5599512820@nixpkgs.nixlore.dev>
In-Reply-To: <531273@nixpkgs.nixlore.dev>
References: <531273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531273#issuecomment-5599512820
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531273-to-release-26.05 origin/release-26.05
cd .worktree/backport-531273-to-release-26.05
git switch --create backport-531273-to-release-26.05
git cherry-pick -x f3423127d8113ee8a1d1b6ea7e903bee63f461fb
```
