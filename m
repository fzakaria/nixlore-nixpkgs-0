From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: don't depend on cargoDeps internal directory naming
Date: Mon, 08 Jun 2026 08:40:47 +0000
Message-ID: <529334.c4646856873@nixpkgs.nixlore.dev>
In-Reply-To: <529334@nixpkgs.nixlore.dev>
References: <529334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529334#issuecomment-4646856873
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529334-to-release-26.05 origin/release-26.05
cd .worktree/backport-529334-to-release-26.05
git switch --create backport-529334-to-release-26.05
git cherry-pick -x 8749dbcdaa2c408080229bc1cac92cce7a0743df 7389ed765b520058c5468fef824c51d4e35f0b2a cf0796a59faebfd6328ca5efb727ae2911a2ade4 26f5179fc24b2e06584c7a13fc0c5801b338b91c 763584c28b635944c8a83c63f4afdba3223fecc0
```
