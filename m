From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 15:52:31 +0000
Message-ID: <516109.c4366560596@nixpkgs.nixlore.dev>
In-Reply-To: <516109@nixpkgs.nixlore.dev>
References: <516109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516109#issuecomment-4366560596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-516109-to-release-25.11 origin/release-25.11
cd .worktree/backport-516109-to-release-25.11
git switch --create backport-516109-to-release-25.11
git cherry-pick -x 2e733c9abfe237a75b15b38c23042e322918dcd5 9711ace54523b15f791c4d60c6a4ae4981688088
```
