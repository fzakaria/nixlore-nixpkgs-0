From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Sat, 03 Oct 2026 16:31:30 +0000
Message-ID: <504200.c5971107699@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5971107699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-504200-to-release-26.05 origin/release-26.05
cd .worktree/backport-504200-to-release-26.05
git switch --create backport-504200-to-release-26.05
git cherry-pick -x de78ca592b4d84753dfdf1bbf303aa8f933770a1 aa3b69e24eebc59cee2b0cbe4cce1b5ee9ed7ef5 67561da780e0ea9e215121b7cd74a50d50f87fc5 49a7c9be551ed365441137fff9d95017d1822b50 a6ec8aafe9e6bdedcd574bb017217b9aa55445e4 ff10ae4d748e86f141ce24cbfd903f635b896248 93db3aca12afe21f43bd6fe1d93b75b7157e93b2 36553f6ee17d6105b5206ea72942397a9372f8ed
```
