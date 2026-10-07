From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knot-resolver_6: 6.4.2 -> 6.5.0
Date: Wed, 07 Oct 2026 06:46:11 +0000
Message-ID: <569096.c6032561176@nixpkgs.nixlore.dev>
In-Reply-To: <569096@nixpkgs.nixlore.dev>
References: <569096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569096#issuecomment-6032561176
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-569096-to-release-26.05 origin/release-26.05
cd .worktree/backport-569096-to-release-26.05
git switch --create backport-569096-to-release-26.05
git cherry-pick -x f5a7fb0cfb27694010888bcf1c824371a1f6c0c5 188c4a34f327a2767db65260fbb34a82694ad635 467bfde22b111ac08ca33997ba71e373a510f5e6 ea99ba1a63ff90243a0dbb3a8d68ce34ed714b00
```
