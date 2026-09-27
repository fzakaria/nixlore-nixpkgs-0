From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-podman: 129 -> 131
Date: Sun, 27 Sep 2026 11:41:05 +0000
Message-ID: <560114.c5855508332@nixpkgs.nixlore.dev>
In-Reply-To: <560114@nixpkgs.nixlore.dev>
References: <560114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560114#issuecomment-5855508332
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560114-to-release-26.05 origin/release-26.05
cd .worktree/backport-560114-to-release-26.05
git switch --create backport-560114-to-release-26.05
git cherry-pick -x fa6c4534eba85cfc9c4b4cc04448d618c896859b
```
