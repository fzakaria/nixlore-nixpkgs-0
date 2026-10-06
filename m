From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Tue, 06 Oct 2026 22:33:51 +0000
Message-ID: <507572.c6026680617@nixpkgs.nixlore.dev>
In-Reply-To: <507572@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#issuecomment-6026680617
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now needs a rebase and another patch for Pytest 9 support. Also, converting both to `__structuredAttrs` and `fetchpatch2`. Filed upstream https://github.com/abelcheung/pytest-revealtype-injector/issues/36 for Pytest 9 support.
