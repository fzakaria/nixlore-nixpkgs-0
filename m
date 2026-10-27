From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: use electron_43
Date: Tue, 27 Oct 2026 17:39:55 +0000
Message-ID: <577268.c6449215280@nixpkgs.nixlore.dev>
In-Reply-To: <577268@nixpkgs.nixlore.dev>
References: <577268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577268#issuecomment-6449215280
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577268-to-release-26.05 origin/release-26.05
cd .worktree/backport-577268-to-release-26.05
git switch --create backport-577268-to-release-26.05
git cherry-pick -x 103297f46a8d842258843207e20e95af5d571123
```
