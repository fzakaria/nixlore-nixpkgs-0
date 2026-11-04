From: "Graham J. Norris" <oss@grahamjnorris.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scnlib: init at 4.0.1
Date: Wed, 04 Nov 2026 05:38:49 +0000
Message-ID: <582999.patch.99f53b7aaf97@nixpkgs.nixlore.dev>
In-Reply-To: <582999@nixpkgs.nixlore.dev>
References: <582999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582999/commits/99f53b7aaf970fffef74dbc4233becfaacd769b9
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[scnlib](https://github.com/eliaskosunen/scnlib) is an implementation
of scanf for modern C++.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scnlib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/scnlib/package.nix b/pkgs/by-name/sc/scnlib/package.nix
index fdc473e902b3..33d79e823028 100644
--- a/pkgs/by-name/sc/scnlib/package.nix
+++ b/pkgs/by-name/sc/scnlib/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   nativeBuildInputs = [ cmake ];
