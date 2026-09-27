From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 27.0.1-58670 -> 27.0.2-58673
Date: Sun, 27 Sep 2026 15:07:14 +0000
Message-ID: <566726.c5857035870@nixpkgs.nixlore.dev>
In-Reply-To: <566726@nixpkgs.nixlore.dev>
References: <566726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566726#issuecomment-5857035870
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-566726-to-release-26.05 origin/release-26.05
cd .worktree/backport-566726-to-release-26.05
git switch --create backport-566726-to-release-26.05
git cherry-pick -x 226c7e8b52e05402646d8015a43c4c23417127be
```
