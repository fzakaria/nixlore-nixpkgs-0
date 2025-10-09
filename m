From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8..10}.vmr: fix darwin build
Date: Thu, 09 Oct 2025 16:33:43 +0000
Message-ID: <449614.c3386627329@nixpkgs.nixlore.dev>
In-Reply-To: <449614@nixpkgs.nixlore.dev>
References: <449614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449614#issuecomment-3386627329
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449614-to-release-25.05 origin/release-25.05
cd .worktree/backport-449614-to-release-25.05
git switch --create backport-449614-to-release-25.05
git cherry-pick -x 1d94a658577061fd63ae71adc465ae7fcf91e560
```
