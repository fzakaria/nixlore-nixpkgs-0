From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Fri, 06 Mar 2026 05:27:50 +0000
Message-ID: <488014.c4009673963@nixpkgs.nixlore.dev>
In-Reply-To: <488014@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#issuecomment-4009673963
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-488014-to-release-25.11 origin/release-25.11
cd .worktree/backport-488014-to-release-25.11
git switch --create backport-488014-to-release-25.11
git cherry-pick -x 516a14cd33a4665fbc89ad25846e49f9a53ab0da 3dc5545d5178ada55859f9897fd0ffda8f5b0cbe b486dfb1ab003e95746b68e1d904f82b1dd27e7e 5991eab94f05841f55bb364fade93878f2d0ea7a dbb164c7590ebbf7e997322e155273aeac1c98ba c0d434bf4025fc81b6adb873e8e666d0a4c66d5a ee016757f578ffb2cc01832f9386dfda3188e5df 7fe44998ab73c1620e0410c22bd831ee13fcef80
```
