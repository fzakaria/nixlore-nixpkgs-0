From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm-gps-map:_patch_libsoup_2.4_=E2=86=92_3.0?=
Date: Wed, 30 Jul 2025 10:16:17 +0000
Message-ID: <429473.c3135683442@nixpkgs.nixlore.dev>
In-Reply-To: <429473@nixpkgs.nixlore.dev>
References: <429473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429473#issuecomment-3135683442
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to fetch the patches out of the Debian repo's 1.2.0-4 release tag. Should it instead reference by the commit hash? I.e., `https://salsa.debian.org/debian-gis-team/osm-gps-map/-/raw/d2224755698c9f57c18273601fe6239a0d290684/debian/patches/0001-Drop-support-for-libsoup-older-than-2.42.patch`?

`d2224` is where they added the patch (this was two years ago and is merged into their `master` and `1.2.0-4`, so no risk of getting garbage-collected hopefully — I'm not sure what unmerged PRs you were referring to).
