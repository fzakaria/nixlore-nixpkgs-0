From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: allow to patch the conf file for check phase and warn users
Date: Tue, 06 Oct 2026 04:33:40 +0000
Message-ID: <528138.c6009395095@nixpkgs.nixlore.dev>
In-Reply-To: <528138@nixpkgs.nixlore.dev>
References: <528138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528138#issuecomment-6009395095
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528138-to-release-26.05 origin/release-26.05
cd .worktree/backport-528138-to-release-26.05
git switch --create backport-528138-to-release-26.05
git cherry-pick -x f7df51ad6d631cf1fbb1ac64f9bf474b90f0a1dc
```
