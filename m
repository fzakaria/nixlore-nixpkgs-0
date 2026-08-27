From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: 3.3 -> 3.4
Date: Thu, 27 Aug 2026 02:43:58 +0000
Message-ID: <556896.patch.644204b406e5@nixpkgs.nixlore.dev>
In-Reply-To: <556896@nixpkgs.nixlore.dev>
References: <556896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556896/commits/644204b406e57a0943f711f63bb4be1db68b8897
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed up `checkPhase`
`--replace` is deprecated, so replaced with `--replace-fail`
Added new `propagatedBuildInputs` dep `shapely`

Co-authored-by: Markus Hauck <markus1189@gmail.com>
---
[nixlore: this commit changes 54052 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/644204b406e57a0943f711f63bb4be1db68b8897.patch
