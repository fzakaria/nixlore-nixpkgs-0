From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: fix typos in md files
Date: Tue, 09 Sep 2025 08:04:14 +0000
Message-ID: <439306.c3269421172@nixpkgs.nixlore.dev>
In-Reply-To: <439306@nixpkgs.nixlore.dev>
References: <439306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439306#issuecomment-3269421172
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-439306-to-release-25.05 origin/release-25.05
cd .worktree/backport-439306-to-release-25.05
git switch --create backport-439306-to-release-25.05
git cherry-pick -x 1e82a2f358a50a453388a586c4741be19c5ab440 7b646b7f6d2baef403c318119a072d728fdf38ce bc28bc583a76c66c68798f8b915aa97549b2b5fc 0849a4f6cd1b47ab4db9883d0021462ab6ee4016 5b8a747acd7702c9d59809d522dacce404240206 807ce4b7b340eb5bdb9439e1183172a80a208ad1 ed23526c32f4f3cb0761b8682cb6f60c344281d2 78f10f55a2ca392aa870d9bae5b3f5fb30c147e5 64fb0fc99b32923933d72dcf7932934c64fb3766 010527b7d56a6b2c7064b89dfd3e8857b87da3bd
```
