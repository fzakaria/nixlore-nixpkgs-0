From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.32.7 -> 0.32.11
Date: Fri, 14 Aug 2026 16:38:39 +0000
Message-ID: <552680.c5295795506@nixpkgs.nixlore.dev>
In-Reply-To: <552680@nixpkgs.nixlore.dev>
References: <552680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552680#issuecomment-5295795506
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-552680-to-release-26.05 origin/release-26.05
cd .worktree/backport-552680-to-release-26.05
git switch --create backport-552680-to-release-26.05
git cherry-pick -x 1e3b4d12bc37358417b74f6c957541340b240131 6d9be5f06ff471c83dc849cfb9e64874ef172538 d1645f33cfa1cb939336bff42f866078ac7668ac
```
