From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_openrgb:_0.9_=E2=86=92_1.0rc2?=
Date: Wed, 07 Jan 2026 09:05:11 +0000
Message-ID: <477198.c3717924596@nixpkgs.nixlore.dev>
In-Reply-To: <477198@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198#issuecomment-3717924596
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested the plugins? Do they work yet? 

I've updated the two plugins that are packaged in nixpkgs to the relevant 1.0rc2 versions. I've checked that these build.

I've not used openrgb plugins before, so I'm probably not the best person to test actually installing or using them.

Plugins API 4 has breaking changes, so any out-of-tree plugin packages may also need updating by their respective users/maintainers. Hence the release note.

EDIT: as per https://github.com/NixOS/nixpkgs/pull/477198#discussion_r2672155383, plugins have now been tested as working.
