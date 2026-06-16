From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Tue, 16 Jun 2026 21:47:38 +0000
Message-ID: <521906.c4723920800@nixpkgs.nixlore.dev>
In-Reply-To: <521906@nixpkgs.nixlore.dev>
References: <521906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521906#issuecomment-4723920800
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521906-to-release-25.11 origin/release-25.11
cd .worktree/backport-521906-to-release-25.11
git switch --create backport-521906-to-release-25.11
git cherry-pick -x 0085f4f7a8c03cac61915396708feb96f8895c7b 391d69d880514742b8612cbcd6480b5a8c3c08b5
```
