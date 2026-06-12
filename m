From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron_{40,41,42}: updates
Date: Fri, 12 Jun 2026 06:24:50 +0000
Message-ID: <529205.c4688062158@nixpkgs.nixlore.dev>
In-Reply-To: <529205@nixpkgs.nixlore.dev>
References: <529205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529205#issuecomment-4688062158
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529205-to-release-25.11 origin/release-25.11
cd .worktree/backport-529205-to-release-25.11
git switch --create backport-529205-to-release-25.11
git cherry-pick -x 503b3f200261965149a6721a0ecda24f7e2a3377 28cf837ea7068a288fec7eb7d588d69cd4f11203 2765b648f9e76393b676afb1e162dc8256ab5fdd 729b5f94e59fd18c84e118d3dab114b15a7575b3 523d7b5c8c5297cbe1b4c3ccfd2c0d32d5d6039c 14459880caa8d4463d354768517724c2e0c7cd2b fb7577616374dd54f0e4a127b9ee30cb7b60bcf8 e9abfa86b08b6d17133eccc69cff51053602a22b d9cf234350c4f82fdb3edf31c6bb9cdcb2f0be67
```
