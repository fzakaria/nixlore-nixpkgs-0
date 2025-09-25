From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-ptb: 0.0.160 -> 0.0.161
Date: Thu, 25 Sep 2025 04:55:01 +0000
Message-ID: <445596.c3332142985@nixpkgs.nixlore.dev>
In-Reply-To: <445596@nixpkgs.nixlore.dev>
References: <445596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445596#issuecomment-3332142985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-445596-to-release-25.05 origin/release-25.05
cd .worktree/backport-445596-to-release-25.05
git switch --create backport-445596-to-release-25.05
git cherry-pick -x c948901ab9c9d89b6a4a330c4bb840d18c18b1ce
```
