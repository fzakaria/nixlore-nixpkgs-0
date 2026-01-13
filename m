From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-01-06 -> 0-unstable-2026-01-09
Date: Tue, 13 Jan 2026 00:23:47 +0000
Message-ID: <479529.patch.5eeeb3775880@nixpkgs.nixlore.dev>
In-Reply-To: <479529@nixpkgs.nixlore.dev>
References: <479529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479529/commits/5eeeb3775880758992249e36b15915bcde74e840
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 771643576542..cc2d853ac8ed 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-01-06";
+  version = "0-unstable-2026-01-09";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "b9a2bbdea71aa8114e2de0d6e944d322ead76a97";
-    hash = "sha256-364KKrs0g6VgmyTKDhHVYUK+VERc32qFAbxZAjXG4kU=";
+    rev = "1d3af0ff6899a96a4fb916806696e563c1accb80";
+    hash = "sha256-XLKuQPCXAsH1qpC8Sw6AFSwXhl10pD0X1PSaRIhrnzs=";
     fetchSubmodules = true;
   };
 
