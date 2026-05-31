From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: construct package set with overrideScope
Date: Sun, 31 May 2026 13:06:27 +0000
Message-ID: <526304.c4586772510@nixpkgs.nixlore.dev>
In-Reply-To: <526304@nixpkgs.nixlore.dev>
References: <526304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526304#issuecomment-4586772510
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-526304-to-release-26.05 origin/release-26.05
cd .worktree/backport-526304-to-release-26.05
git switch --create backport-526304-to-release-26.05
git cherry-pick -x 05c5c4ff327fe6945203f59e82af3748fb1f47e1 761d74ba172d7e3cf64f0543ce709319557f8518 ed1de9a708adc99e103e647b217e99b081741314 5230f3e0dc760a0d3daa66bf7df8061b756cda43
```
