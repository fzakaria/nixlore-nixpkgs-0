From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: fix cross compile
Date: Sat, 31 Jan 2026 12:03:45 +0000
Message-ID: <474586.c3828269778@nixpkgs.nixlore.dev>
In-Reply-To: <474586@nixpkgs.nixlore.dev>
References: <474586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474586#issuecomment-3828269778
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-474586-to-release-25.11 origin/release-25.11
cd .worktree/backport-474586-to-release-25.11
git switch --create backport-474586-to-release-25.11
git cherry-pick -x 7a2727154913a70f3c7102e608a608a3e7c70672 e7a4c6ced979298c8c97d84a8596736e5e9752a3 624d04074e6ebcfa7889c33b1552a7f8d20ead7f
```
