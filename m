From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.18.1 -> 6.19.0
Date: Tue, 29 Sep 2026 19:58:24 +0000
Message-ID: <564066.c5897634753@nixpkgs.nixlore.dev>
In-Reply-To: <564066@nixpkgs.nixlore.dev>
References: <564066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564066#issuecomment-5897634753
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-564066-to-release-26.05 origin/release-26.05
cd .worktree/backport-564066-to-release-26.05
git switch --create backport-564066-to-release-26.05
git cherry-pick -x 1ec1f11a5e131f9693bd6b057551fe15a465ff3b
```
