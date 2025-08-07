From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.24 -> 1.3.25
Date: Thu, 07 Aug 2025 16:38:39 +0000
Message-ID: <430202.c3164964387@nixpkgs.nixlore.dev>
In-Reply-To: <430202@nixpkgs.nixlore.dev>
References: <430202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430202#issuecomment-3164964387
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430202-to-release-25.05 origin/release-25.05
cd .worktree/backport-430202-to-release-25.05
git switch --create backport-430202-to-release-25.05
git cherry-pick -x 41698ced6cef1907110a641a8d14bda6b446f9f0
```
