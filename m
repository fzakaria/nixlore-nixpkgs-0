From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] captive-browser: set meta.mainProgram, update source to codeberg
Date: Fri, 28 Aug 2026 18:13:11 +0000
Message-ID: <555645.c5456104087@nixpkgs.nixlore.dev>
In-Reply-To: <555645@nixpkgs.nixlore.dev>
References: <555645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555645#issuecomment-5456104087
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555645-to-release-26.05 origin/release-26.05
cd .worktree/backport-555645-to-release-26.05
git switch --create backport-555645-to-release-26.05
git cherry-pick -x a3cc2595d50b738903421ace3f75518fdcfcb558 cd87d51f65305d26cf1ab80c83c3cfbbbf1a1621
```
