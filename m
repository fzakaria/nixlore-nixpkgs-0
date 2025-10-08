From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.126.0 -> 1.127.0
Date: Wed, 08 Oct 2025 15:36:42 +0000
Message-ID: <449827.c3382149605@nixpkgs.nixlore.dev>
In-Reply-To: <449827@nixpkgs.nixlore.dev>
References: <449827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449827#issuecomment-3382149605
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449827-to-release-25.05 origin/release-25.05
cd .worktree/backport-449827-to-release-25.05
git switch --create backport-449827-to-release-25.05
git cherry-pick -x 37ca1da7600b7634ea7d715244bcda18340c0ecf
```
