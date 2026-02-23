From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-02-16 -> 0-unstable-2026-02-23
Date: Mon, 23 Feb 2026 11:54:22 +0000
Message-ID: <493295.patch.b653c6d757af@nixpkgs.nixlore.dev>
In-Reply-To: <493295@nixpkgs.nixlore.dev>
References: <493295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493295/commits/b653c6d757af60250128f9e466f1f3638ec5946b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 89802fe44d72..5e744594025b 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-02-16";
+  version = "0-unstable-2026-02-23";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "e6cc53c5631060f50f3af6525dfc9d0336dd4275";
-    hash = "sha256-uSEttpEosEUXKeG7abAl4VSa8erp8d+A7QwFG2Tmz+U=";
+    rev = "c04fba4ff0048acdaac7b98031fa3ebf06f09bdd";
+    hash = "sha256-dWtEk9uweOqZnOXz+y2fc7Hn8d/Ct8PXULIFB8S7Sy0=";
     fetchSubmodules = true;
   };
 
