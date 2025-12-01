From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gollum: remove services.gollum.local-time option
Date: Mon, 01 Dec 2025 18:12:33 +0000
Message-ID: <466806.c3598129709@nixpkgs.nixlore.dev>
In-Reply-To: <466806@nixpkgs.nixlore.dev>
References: <466806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466806#issuecomment-3598129709
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-466806-to-release-25.05 origin/release-25.05
cd .worktree/backport-466806-to-release-25.05
git switch --create backport-466806-to-release-25.05
git cherry-pick -x a2ad9d8e6df3095073d839aa3bb5f4b644cd0fec
```
