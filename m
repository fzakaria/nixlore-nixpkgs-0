From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat{-uos}: remove mitigated vulnerability
Date: Wed, 11 Feb 2026 07:44:05 +0000
Message-ID: <489319.c3882847824@nixpkgs.nixlore.dev>
In-Reply-To: <489319@nixpkgs.nixlore.dev>
References: <489319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489319#issuecomment-3882847824
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489319-to-release-25.11 origin/release-25.11
cd .worktree/backport-489319-to-release-25.11
git switch --create backport-489319-to-release-25.11
git cherry-pick -x a8c00aa0acdaf0749bd347d55ad7635c799b327e cf316277595fc1f3627da1d745e8a50bff55e06a
```
