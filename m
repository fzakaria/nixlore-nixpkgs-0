From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: 2.2.2 -> 2.2.3
Date: Sat, 06 Dec 2025 03:26:58 +0000
Message-ID: <467618.c3619402011@nixpkgs.nixlore.dev>
In-Reply-To: <467618@nixpkgs.nixlore.dev>
References: <467618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467618#issuecomment-3619402011
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-467618-to-release-25.11 origin/release-25.11
cd .worktree/backport-467618-to-release-25.11
git switch --create backport-467618-to-release-25.11
git cherry-pick -x c060930dd40611defd82bf4876fa70d7837dbed9
```
