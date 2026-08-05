From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: add glycin-thumbnailer and gst-thumbnailers
Date: Wed, 05 Aug 2026 23:41:04 +0000
Message-ID: <535931.c5198634061@nixpkgs.nixlore.dev>
In-Reply-To: <535931@nixpkgs.nixlore.dev>
References: <535931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535931#issuecomment-5198634061
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535931-to-release-26.05 origin/release-26.05
cd .worktree/backport-535931-to-release-26.05
git switch --create backport-535931-to-release-26.05
git cherry-pick -x a13398a4e7d060143ced2b03929aabb88b83e69a 64262df5c3cd5405117ac819d3770ffbd7c7b7e0
```
