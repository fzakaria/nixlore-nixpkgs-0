From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agari: 0.24.0 -> 0.27.0
Date: Fri, 09 Oct 2026 07:56:33 +0000
Message-ID: <572041.patch.df5022680f8f@nixpkgs.nixlore.dev>
In-Reply-To: <572041@nixpkgs.nixlore.dev>
References: <572041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572041/commits/df5022680f8f6180bc1a42e157d09c0bece8df0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agari/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/agari/package.nix b/pkgs/by-name/ag/agari/package.nix
index b46ca0b9225f..921d558b50a2 100644
--- a/pkgs/by-name/ag/agari/package.nix
+++ b/pkgs/by-name/ag/agari/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agari";
-  version = "0.24.0";
+  version = "0.27.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "agari-industries";
     repo = "agari";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-okJ1AJ0hVAkK9E9DXm6s+LO5moPiRdswhpDt2tDxego=";
+    hash = "sha256-rsnGwlkHhBDUlGWGDFGyl++pfSYknygcbLZlRcRjYM0=";
   };
 
-  cargoHash = "sha256-52zuMizvGVMleFHXu3rKaq+7B6PbsrJtQoPPvDUBcv8=";
+  cargoHash = "sha256-TGsKgTbCkJDme9ZQHaQiMQFR3kVf4kSccQ4FaxjYX2I=";
 
   nativeBuildInputs = [ python3 ];
 
