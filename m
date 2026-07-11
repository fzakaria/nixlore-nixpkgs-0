From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: add override for web version
Date: Sat, 11 Jul 2026 21:16:21 +0000
Message-ID: <539062.c4948787537@nixpkgs.nixlore.dev>
In-Reply-To: <539062@nixpkgs.nixlore.dev>
References: <539062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539062#issuecomment-4948787537
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539062-to-release-26.05 origin/release-26.05
cd .worktree/backport-539062-to-release-26.05
git switch --create backport-539062-to-release-26.05
git cherry-pick -x a9b06ca330b2c6f3c4dd206d5eb0c6f80e5fd539 93de10dc0d3b4ee080f1cdb70da6cc9bdf10883a
```
