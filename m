From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langgraph-{checkpoint,-checkpoint-mongodb}: update and fix from python update script
Date: Sat, 28 Feb 2026 03:19:50 +0000
Message-ID: <493459.c3976229850@nixpkgs.nixlore.dev>
In-Reply-To: <493459@nixpkgs.nixlore.dev>
References: <493459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493459#issuecomment-3976229850
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493459-to-release-25.11 origin/release-25.11
cd .worktree/backport-493459-to-release-25.11
git switch --create backport-493459-to-release-25.11
git cherry-pick -x b98c7ea4af439e436b768a599be065c128af5036 6a8c9fb83fc8e6360fa68d81b280577b48a4c36d 4d7e5d825b33c04c5abe399df834d41e12cb8342
```
