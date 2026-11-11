From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_linux:_non=E2=80=90trivial_builder_clean?= =?utf-8?q?=E2=80=90ups?=
Date: Wed, 11 Nov 2026 14:21:29 +0000
Message-ID: <571142.c6798334799@nixpkgs.nixlore.dev>
In-Reply-To: <571142@nixpkgs.nixlore.dev>
References: <571142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6798334799
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also affects powerpc64le-linux (`pkgsCross.powernv`), which is maybe a *tiny bit* more relevant to ppl, and avoids that endianness mismatch error on current master when doing a cross build.
