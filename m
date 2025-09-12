From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: september 2025 releases
Date: Fri, 12 Sep 2025 18:36:46 +0000
Message-ID: <441849.c3286435984@nixpkgs.nixlore.dev>
In-Reply-To: <441849@nixpkgs.nixlore.dev>
References: <441849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441849#issuecomment-3286435984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-441849-to-release-25.05 origin/release-25.05
cd .worktree/backport-441849-to-release-25.05
git switch --create backport-441849-to-release-25.05
git cherry-pick -x 5037e7d3e681719bb66064936c28b6d8361e4002 58cdbb2bd00b8d9ee6641a1888076cb04ef2e307 5c2607e40b0b6b1e80ccaac4db111ecd152ec016 7dd22dc67651173b31847c6fcf586375c5fe81eb 95d2fb1dd54dcb7fb61cdec0ee768397cf29a711 407660a3c3cab3840a50e80ed735fc4b229311a2 ee87b4597a37fd3270d7285084abd2547fc47410 ee038659901977270a143b27592ac82fc6146399 68c421b2fc2244eb39dc491222c77e34afe67ed3
```
