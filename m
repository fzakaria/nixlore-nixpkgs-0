From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add wayland to libraries
Date: Fri, 26 Jun 2026 18:48:58 +0000
Message-ID: <531467.c4812481464@nixpkgs.nixlore.dev>
In-Reply-To: <531467@nixpkgs.nixlore.dev>
References: <531467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531467#issuecomment-4812481464
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-531467-to-release-26.05 origin/release-26.05
cd .worktree/backport-531467-to-release-26.05
git switch --create backport-531467-to-release-26.05
git cherry-pick -x 10508dabe4d9b7e053b4093bff427eef5613bc6c
```
