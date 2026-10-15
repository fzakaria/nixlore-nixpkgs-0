From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {samply, jotdown, typical, skate, python-launcher}: adopt
Date: Thu, 15 Oct 2026 12:50:27 +0000
Message-ID: <565527.c6192469234@nixpkgs.nixlore.dev>
In-Reply-To: <565527@nixpkgs.nixlore.dev>
References: <565527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565527#issuecomment-6192469234
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565527-to-release-26.05 origin/release-26.05
cd .worktree/backport-565527-to-release-26.05
git switch --create backport-565527-to-release-26.05
git cherry-pick -x ea9fbf975da8f199cae466ba5345e1315be6baa8 cf96fb544d6d4a91cfabb0841eb133d0cd846e6a 64b0a4027d9f0c367afae3804d81c06093c07b11 4cbdf0e38639885404483e5615166d0097854252 4751a6f0f968d633effcdbc14ecbcbb88f4f7d91
```
