From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {openexr_2,ilmbase}: Replace meta.insecure with meta.knownVulnerabilities
Date: Tue, 31 Mar 2026 16:17:04 +0000
Message-ID: <501924.c4163819886@nixpkgs.nixlore.dev>
In-Reply-To: <501924@nixpkgs.nixlore.dev>
References: <501924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501924#issuecomment-4163819886
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-501924-to-release-25.11 origin/release-25.11
cd .worktree/backport-501924-to-release-25.11
git switch --create backport-501924-to-release-25.11
git cherry-pick -x 148bd87563903dad18e994e341a459e6e3512275 db9e17da82c3f7d7c1a47c989c36844ab6eac518 4b7353eeb5bb6d456a862d01105b66a419f8d0b2
```
