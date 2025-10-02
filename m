From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django_5_2: 5.2.6 -> 5.2.7; python3Packages.django_5_1: 5.1.12 -> 5.1.13
Date: Thu, 02 Oct 2025 15:59:32 +0000
Message-ID: <448012.c3361986572@nixpkgs.nixlore.dev>
In-Reply-To: <448012@nixpkgs.nixlore.dev>
References: <448012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448012#issuecomment-3361986572
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-448012-to-release-25.05 origin/release-25.05
cd .worktree/backport-448012-to-release-25.05
git switch --create backport-448012-to-release-25.05
git cherry-pick -x 4aad373382d54920a4987d85337b6cd3f52e894a 0266e36ed7ba9b55cc7eef391f998b6ea8ec8937
```
