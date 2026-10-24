From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext-qt: 1.237.2.0 -> 1.237.3.0
Date: Sat, 24 Oct 2026 01:28:30 +0000
Message-ID: <578126.patch.a9810be6bedb@nixpkgs.nixlore.dev>
In-Reply-To: <578126@nixpkgs.nixlore.dev>
References: <578126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578126/commits/a9810be6bedb5f6683a9263d63d172e2e08d7440
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 8 ++++----
 pkgs/by-name/cu/cudatext/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 67c0f90bf56a..067c5b7dfc15 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -16,8 +16,8 @@
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.10.05",
-    "hash": "sha256-am6sT1e7zzO7oUVNEz09I54Ee6J9p0ErJNlTTu/b/YQ="
+    "rev": "2026.10.19",
+    "hash": "sha256-nWSa4F8otYasAJVGSqZVgFVMLA6J2XqYxaDC0VA1hPg="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
@@ -51,7 +51,7 @@
   },
   "bgrabitmap": {
     "owner": "bgrabitmap",
-    "rev": "v11.6.8",
-    "hash": "sha256-g6ujLtG1JetOuY/bv3MIL/sDq5RIm8fvWyJBlmUwCDA="
+    "rev": "v11.6.9",
+    "hash": "sha256-FXD2VHnEEyfuqUNCHCbzQzb+a6zawsKVk5ORxupgqeY="
   }
 }
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index 5cda38bdde48..c423fd5fc0f6 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.237.2.0";
+  version = "1.237.3.0";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-K2GGfgWyXV92s6TEWP4T2qfWFF4QRXmxaaGUoidP8oE=";
+    hash = "sha256-17cWvMXpJC4fZ4KEBMBF0DzeLczeA8cxeMCnI6MgyN8=";
   };
 
   patches = [
