From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.elpi: 3.7.1 -> 3.8.0
Date: Mon, 21 Sep 2026 11:21:02 +0000
Message-ID: <564487.c5759652983@nixpkgs.nixlore.dev>
In-Reply-To: <564487@nixpkgs.nixlore.dev>
References: <564487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564487#issuecomment-5759652983
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564487-to-release-26.05 origin/release-26.05
cd .worktree/backport-564487-to-release-26.05
git switch --create backport-564487-to-release-26.05
git cherry-pick -x 3fa51cd0df0fd1adab3f3d243cbc7a55d8f84d70 e12ac3d04435a409db95cc6586e602a65b8cf2cb
```
