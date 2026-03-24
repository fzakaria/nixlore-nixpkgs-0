From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Tue, 24 Mar 2026 16:44:00 +0000
Message-ID: <502666.c4119767483@nixpkgs.nixlore.dev>
In-Reply-To: <502666@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#issuecomment-4119767483
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502666-to-release-25.11 origin/release-25.11
cd .worktree/backport-502666-to-release-25.11
git switch --create backport-502666-to-release-25.11
git cherry-pick -x 207cdb9ef119dc60a7431e03d48b210c9bf24fbc
```
