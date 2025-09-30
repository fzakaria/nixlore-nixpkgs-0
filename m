From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Tue, 30 Sep 2025 14:58:56 +0000
Message-ID: <435930.c3352621319@nixpkgs.nixlore.dev>
In-Reply-To: <435930@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#issuecomment-3352621319
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435930-to-release-25.05 origin/release-25.05
cd .worktree/backport-435930-to-release-25.05
git switch --create backport-435930-to-release-25.05
git cherry-pick -x 2196fed2b641f24b838b31d519d00cb622b495eb e27f6eba7c2cad16ad5f10dae220830abb68321a 49548431d7d7003c044a289cbbc71eeaaf4e40d0
```
