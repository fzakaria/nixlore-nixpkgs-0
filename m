From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.conan: 0.0.6 -> 0.0.7
Date: Mon, 02 Mar 2026 13:57:09 +0000
Message-ID: <495840.patch.b544169500af@nixpkgs.nixlore.dev>
In-Reply-To: <495840@nixpkgs.nixlore.dev>
References: <495840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495840/commits/b544169500afb45967352af0ed19553f18b9a381
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/conan/default.nix b/pkgs/development/ocaml-modules/conan/default.nix
index 17f6b11b875a..d73bdc73e692 100644
--- a/pkgs/development/ocaml-modules/conan/default.nix
+++ b/pkgs/development/ocaml-modules/conan/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchurl,
   buildDunePackage,
-  version ? "0.0.6",
+  version ? "0.0.7",
   ptime,
   re,
   uutf,
@@ -18,7 +18,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/mirage/conan/releases/download/v${version}/conan-${version}.tbz";
-    hash = "sha256-shAle4gXFf+53L+IZ4yFWewq7yZ5WlMEr9WotLvxHhY=";
+    hash = "sha256-4ZbyGLnPRImRQ8vO71i+jlEWYB/FJCSelY7uBuH4dBU=";
   };
 
   propagatedBuildInputs = [
