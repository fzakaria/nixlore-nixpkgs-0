From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mstpd: 0.0.8 -> 0.1.0 (fixes nixosTests.containers-restart_networking)
Date: Tue, 03 Feb 2026 08:16:08 +0000
Message-ID: <476636.c3839773704@nixpkgs.nixlore.dev>
In-Reply-To: <476636@nixpkgs.nixlore.dev>
References: <476636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476636#issuecomment-3839773704
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476636-to-release-25.11 origin/release-25.11
cd .worktree/backport-476636-to-release-25.11
git switch --create backport-476636-to-release-25.11
git cherry-pick -x 846f4af7a5c8c9529b403639365f425c93b90d77 fff32c002caea11faeb13d94c425f269c2a5225d 7109a7914bd5402c961482e5e39a81b7ec5ae942
```
