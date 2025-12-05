From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_32: 2.32.1 -> 2.32.2
Date: Fri, 05 Dec 2025 19:00:52 +0000
Message-ID: <456306.c3618167827@nixpkgs.nixlore.dev>
In-Reply-To: <456306@nixpkgs.nixlore.dev>
References: <456306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456306#issuecomment-3618167827
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-456306-to-release-25.11 origin/release-25.11
cd .worktree/backport-456306-to-release-25.11
git switch --create backport-456306-to-release-25.11
git cherry-pick -x b85e84075341fbff7f043ca8f10bbe8d1b9573f3
```
