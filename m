From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] openbao: 2.6.2 -> 2.6.3
Date: Mon, 28 Sep 2026 22:19:36 +0000
Message-ID: <567902.c5879778548@nixpkgs.nixlore.dev>
In-Reply-To: <567902@nixpkgs.nixlore.dev>
References: <567902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567902#issuecomment-5879778548
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-567902-to-release-26.05 origin/release-26.05
cd .worktree/backport-567902-to-release-26.05
git switch --create backport-567902-to-release-26.05
git cherry-pick -x 0200d6620ed40dce839aa682153a99151cda0c1c
```
