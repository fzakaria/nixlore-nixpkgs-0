From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: january 2026 releases
Date: Thu, 15 Jan 2026 08:38:00 +0000
Message-ID: <479908.c3753561945@nixpkgs.nixlore.dev>
In-Reply-To: <479908@nixpkgs.nixlore.dev>
References: <479908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479908#issuecomment-3753561945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-479908-to-release-25.11 origin/release-25.11
cd .worktree/backport-479908-to-release-25.11
git switch --create backport-479908-to-release-25.11
git cherry-pick -x 3c4d7a5f69dc124c2c10595c818b75a908643789 7ebb234e37dc48b3f748e77abe659e1c511feddf 470f2d98339b1b6100e866c8f413260879c01503 736393de46f0125853c7cc62b1f8f238a61b5deb cb4b72e1d90668beef56b7f05622198330aa3ee7 4931a55a948971bccfd655c893dbd084e394fbe9 7eac5495a3a8b306538bb663172eec631f1d5c41 80c5b9340b705fb7ba19dac275c3c6de51d652ca
```
