From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.6.3 -> 3.6.4
Date: Sun, 19 Apr 2026 14:38:32 +0000
Message-ID: <511223.c4276129831@nixpkgs.nixlore.dev>
In-Reply-To: <511223@nixpkgs.nixlore.dev>
References: <511223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511223#issuecomment-4276129831
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-511223-to-release-25.11 origin/release-25.11
cd .worktree/backport-511223-to-release-25.11
git switch --create backport-511223-to-release-25.11
git cherry-pick -x 76e6acc5f10dfd3800a74113ae7518136323084d
```
