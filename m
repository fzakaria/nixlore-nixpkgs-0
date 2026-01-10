From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] changelogger: 0.6.1 -> 0.7.0, modernize, adopt
Date: Sat, 10 Jan 2026 11:32:06 +0000
Message-ID: <476427.c3732490591@nixpkgs.nixlore.dev>
In-Reply-To: <476427@nixpkgs.nixlore.dev>
References: <476427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476427#issuecomment-3732490591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476427-to-release-25.11 origin/release-25.11
cd .worktree/backport-476427-to-release-25.11
git switch --create backport-476427-to-release-25.11
git cherry-pick -x 53c440273ba8e9d735fb864ce67c335f7a6a090b 7a585f7427b2670a88a2b67af82a0f201a068ed8 1fa6a8ea56f1383fee0c35527f8e5693a5f27556 270d2a860875b715b6cea74b45cf4ff1a589e9b2 624c40579e612d287b134dbd0f62feea24124d30
```
