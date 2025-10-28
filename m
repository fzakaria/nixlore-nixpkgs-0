From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/teams: style review
Date: Tue, 28 Oct 2025 11:06:36 +0000
Message-ID: <456424.c3455905673@nixpkgs.nixlore.dev>
In-Reply-To: <456424@nixpkgs.nixlore.dev>
References: <456424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456424#issuecomment-3455905673
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-456424-to-release-25.05 origin/release-25.05
cd .worktree/backport-456424-to-release-25.05
git switch --create backport-456424-to-release-25.05
git cherry-pick -x 42de52d21a8dd9a4097836aeb06cabf9d52d3de8 81005856bb8a20a720950f450445e5888e28b1c0 3df31aa2555f467b0dcd7d2c6d26a3a465c1e27e
```
