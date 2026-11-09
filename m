From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedds-cxx: 11.0.1 -> 11.1.0
Date: Mon, 09 Nov 2026 16:04:39 +0000
Message-ID: <585550.patch.2badfb26289c@nixpkgs.nixlore.dev>
In-Reply-To: <585550@nixpkgs.nixlore.dev>
References: <585550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585550/commits/2badfb26289c9d7764d6d701d0a7780b1086a3fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedds-cxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedds-cxx/package.nix b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
index 605fccd0a628..9f4bae06d415 100644
--- a/pkgs/by-name/cy/cyclonedds-cxx/package.nix
+++ b/pkgs/by-name/cy/cyclonedds-cxx/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds-cxx";
-  version = "11.0.1";
+  version = "11.1.0";
 
   outputs = [
     "out"
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds-cxx";
     tag = finalAttrs.version;
-    hash = "sha256-O6jNvq8NcwLxL7zIDeNdh10XUJ9FjHb3HYfCCa38cyA=";
+    hash = "sha256-sTplnqRxVvui2YHcTMRjsbvKUxlPezyddS6AQWRbQi0=";
   };
 
   nativeBuildInputs = [ cmake ];
