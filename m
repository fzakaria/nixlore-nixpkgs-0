From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: 2026.1.0-unstable-2026-03-25 -> 2026.1.0-unstable-2026-05-23
Date: Sun, 24 May 2026 19:56:44 +0000
Message-ID: <523742.patch.46a7f173cbf3@nixpkgs.nixlore.dev>
In-Reply-To: <523742@nixpkgs.nixlore.dev>
References: <523742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523742/commits/46a7f173cbf34526c3f4d618ef057f6c4029199a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 1f96d2de2acc..d3198e72627e 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2026.1.0-unstable-2026-03-25";
+  version = "2026.1.0-unstable-2026-05-23";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    rev = "ffd7eb0fab60b9c0b9998fb84e3c8653afdd573f";
-    hash = "sha256-ABvggZ53l8PNunFFOYLgpRliM0naz2o+YqKYbA1vd3s=";
+    rev = "5c4b8f13617b69e4c315a86c0adafdccc01223cd";
+    hash = "sha256-ppUtkudwXAaFipKY554ZgLF/Nqi+hLMy8BMhNc8q8UQ=";
   };
 
   aruco = callPackage ./aruco.nix { };
