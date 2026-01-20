From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.31.2 -> 1.31.3
Date: Tue, 20 Jan 2026 13:06:45 +0000
Message-ID: <481319.c3772801057@nixpkgs.nixlore.dev>
In-Reply-To: <481319@nixpkgs.nixlore.dev>
References: <481319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481319#issuecomment-3772801057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481319-to-release-25.11 origin/release-25.11
cd .worktree/backport-481319-to-release-25.11
git switch --create backport-481319-to-release-25.11
git cherry-pick -x 769087c4119d91456156a18ca87a8faa19dcacae
```
