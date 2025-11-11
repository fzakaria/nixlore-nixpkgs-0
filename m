From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciinema_3: 3.0.0 -> 3.0.1
Date: Tue, 11 Nov 2025 18:28:00 +0000
Message-ID: <455281.c3518236863@nixpkgs.nixlore.dev>
In-Reply-To: <455281@nixpkgs.nixlore.dev>
References: <455281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455281#issuecomment-3518236863
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455281-to-release-25.05 origin/release-25.05
cd .worktree/backport-455281-to-release-25.05
git switch --create backport-455281-to-release-25.05
git cherry-pick -x 6f83d3e436ff0472215d881915831163678a2184 fe2d1f226c91bf6064e913eb65db193aa23f36f3 783c88af4cf5934d0edffad2bb6b09287083fb83
```
