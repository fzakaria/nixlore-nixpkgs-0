From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nemorosa: 0.4.3 -> 0.5.0
Date: Sun, 05 Apr 2026 15:56:56 +0000
Message-ID: <506979.patch.a86ebd63a58f@nixpkgs.nixlore.dev>
In-Reply-To: <506979@nixpkgs.nixlore.dev>
References: <506979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506979/commits/a86ebd63a58f5a042ce341bff5e03d075ef6d184
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nemorosa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemorosa/package.nix b/pkgs/by-name/ne/nemorosa/package.nix
index 821853c9b45f..a1030892425d 100644
--- a/pkgs/by-name/ne/nemorosa/package.nix
+++ b/pkgs/by-name/ne/nemorosa/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nemorosa";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KyokoMiki";
     repo = "nemorosa";
     tag = finalAttrs.version;
-    hash = "sha256-1mP+sdAScXAFp4wjPiSCez6BvzCDgOt/MtGWQv0PD0E=";
+    hash = "sha256-1Heh6iE33IM5SSrXjQMUTOS5xDh+c9nlpzQRNIkUqck=";
   };
 
   # Upstream uses overly strict, fresh version specifiers
