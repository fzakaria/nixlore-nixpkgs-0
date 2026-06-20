From: "M. von Buelow" <gitcommits@von-buelow.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: enable bitmap terminals
Date: Sat, 20 Jun 2026 12:08:58 +0000
Message-ID: <533595.patch.7d33cc0b2264@nixpkgs.nixlore.dev>
In-Reply-To: <533595@nixpkgs.nixlore.dev>
References: <533595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533595/commits/7d33cc0b2264ad9a7421b5fbca6e2b44cc0c5895
X-GitHub-Login: mvonbuelow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optionally enable gnuplot bitmap terminals by passing --with-bitmap-terminals to configure.

This enables legacy bitmap-based terminal drivers (e.g. pbm, epson,
hpljii, hp500c) without introducing additional dependencies.
---
[nixlore: this commit changes 52947 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/7d33cc0b2264ad9a7421b5fbca6e2b44cc0c5895.patch
