From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove remaining `meta = with .*lib;`
Date: Mon, 15 Dec 2025 08:56:48 +0000
Message-ID: <470830.c3654500731@nixpkgs.nixlore.dev>
In-Reply-To: <470830@nixpkgs.nixlore.dev>
References: <470830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470830#issuecomment-3654500731
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470830-to-release-25.11 origin/release-25.11
cd .worktree/backport-470830-to-release-25.11
git switch --create backport-470830-to-release-25.11
git cherry-pick -x 0ca80f625370827998e47ea541d53175d6fd53a3 a269d900c45327855b031274cb62dae58664e6e9 051d28ff161db33e577183a8e27efdd324f51dfa 375419f94cc8dc5df6f740d2fa00517a3d48f562
```
