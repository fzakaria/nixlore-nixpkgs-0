From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.auth_oidc: 1.2.1 -> 1.4.0
Date: Mon, 07 Dec 2026 04:44:38 +0000
Message-ID: <596588.c7472044080@nixpkgs.nixlore.dev>
In-Reply-To: <596588@nixpkgs.nixlore.dev>
References: <596588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596588#issuecomment-7472044080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596588-to-release-26.05 origin/release-26.05
cd .worktree/backport-596588-to-release-26.05
git switch --create backport-596588-to-release-26.05
git cherry-pick -x d8aaf3bd128492f019ee9bf78b650981b29b7bb6
```
