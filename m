From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: fix svg loading
Date: Wed, 10 Dec 2025 03:55:31 +0000
Message-ID: <428697.c3635263599@nixpkgs.nixlore.dev>
In-Reply-To: <428697@nixpkgs.nixlore.dev>
References: <428697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428697#issuecomment-3635263599
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-428697-to-release-25.11 origin/release-25.11
cd .worktree/backport-428697-to-release-25.11
git switch --create backport-428697-to-release-25.11
git cherry-pick -x ddc6508e611f16d12c4d89d4a8ceb777fa6cdf77
```
