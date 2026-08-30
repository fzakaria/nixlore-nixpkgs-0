From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: remove steamwalker
Date: Sun, 30 Aug 2026 14:15:06 +0000
Message-ID: <552267.c5469197501@nixpkgs.nixlore.dev>
In-Reply-To: <552267@nixpkgs.nixlore.dev>
References: <552267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552267#issuecomment-5469197501
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552267-to-release-26.05 origin/release-26.05
cd .worktree/backport-552267-to-release-26.05
git switch --create backport-552267-to-release-26.05
git cherry-pick -x 95914c639538ffe60649d91a3a52d9011acd9edb 463942109d390b06781b5a1a34510710eb5db815
```
