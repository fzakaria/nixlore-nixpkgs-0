From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-httpbin: init at 2.18.3, nixos/go-httpbin: init module
Date: Tue, 29 Jul 2025 14:20:51 +0000
Message-ID: <427717.c3132768373@nixpkgs.nixlore.dev>
In-Reply-To: <427717@nixpkgs.nixlore.dev>
References: <427717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427717#issuecomment-3132768373
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-427717-to-release-25.05 origin/release-25.05
cd .worktree/backport-427717-to-release-25.05
git switch --create backport-427717-to-release-25.05
git cherry-pick -x cf113828ccb314c219dd67969de28114c68c1769 224dc30d39666971172f070541145ac865e35e89 e1b8c6c49379913cf22cbcabd9a0d0dade2cfa03
```
