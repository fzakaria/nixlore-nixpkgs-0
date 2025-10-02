From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.6.1 -> 0.7.0
Date: Thu, 02 Oct 2025 16:32:41 +0000
Message-ID: <447998.c3362096200@nixpkgs.nixlore.dev>
In-Reply-To: <447998@nixpkgs.nixlore.dev>
References: <447998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447998#issuecomment-3362096200
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-447998-to-release-25.05 origin/release-25.05
cd .worktree/backport-447998-to-release-25.05
git switch --create backport-447998-to-release-25.05
git cherry-pick -x 1728bb50b8b5890c40b19d3ecfc7fc246515921e
```
