From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] avogadrolibs: drop unused `msgpack` dependency
Date: Sun, 14 Sep 2025 21:48:55 +0000
Message-ID: <443007.patch.eea247c9ec61@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/eea247c9ec61b74d171f0e0dcf6bcdcb13fe21fb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mmtf-cpp` now propagates `msgpack-cxx`.
---
 .../libraries/science/chemistry/avogadrolibs/default.nix        | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
index e30e14e4b031..1fc609f3f572 100644
--- a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
+++ b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
@@ -12,7 +12,6 @@
   python3,
   libarchive,
   libmsym,
-  msgpack,
   qttools,
   wrapQtAppsHook,
 }:
@@ -78,7 +77,6 @@ stdenv.mkDerivation rec {
     glew
     libarchive
     libmsym
-    msgpack
     qttools
   ];
 
