From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.3.0-dev.1 -> 1.3.1
Date: Thu, 24 Sep 2026 20:49:03 +0000
Message-ID: <564343.c5822009428@nixpkgs.nixlore.dev>
In-Reply-To: <564343@nixpkgs.nixlore.dev>
References: <564343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564343#issuecomment-5822009428
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564343-to-release-26.05 origin/release-26.05
cd .worktree/backport-564343-to-release-26.05
git switch --create backport-564343-to-release-26.05
git cherry-pick -x 0ebf78ea0a56286b38767779688f45f7cd98caf5 adc63eaabce33d1151c3bd7e3cb4bc341ceb58f9
```
