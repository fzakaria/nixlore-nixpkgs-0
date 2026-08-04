From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix typos
Date: Tue, 04 Aug 2026 01:24:43 +0000
Message-ID: <548474.c5173518856@nixpkgs.nixlore.dev>
In-Reply-To: <548474@nixpkgs.nixlore.dev>
References: <548474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548474#issuecomment-5173518856
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-548474-to-release-26.05 origin/release-26.05
cd .worktree/backport-548474-to-release-26.05
git switch --create backport-548474-to-release-26.05
git cherry-pick -x 39940b557c33554ad2267c87e90a66f16880da08 b28d642b6d75b2f60bff112a1eafe78d3aa0a316 b5e73a0b2daa529a07895aca8f6f521de2c9ed4e 062d2b697e5cdec6653706e79199d42ed995de11 857a1c3a4f784759f1ff4298dab20be9a2cc8858 2176cc9b3fd84b80a231bc02db17eaa018a6a5c3 f7379a5aeca4051a7a3ee3730e341f076c77c57d
```
